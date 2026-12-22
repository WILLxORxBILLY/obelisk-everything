#![allow(dead_code)]
use std::collections::VecDeque;

#[derive(Clone, Copy, PartialEq, Eq, Debug, Default)]
pub struct Val4(pub u8);

impl Val4 {
    pub const NEITHER: Self = Self(0b00);
    pub const IS:      Self = Self(0b01);
    pub const IS_NOT:  Self = Self(0b10);
    pub const BOTH:    Self = Self(0b11);

    #[inline]
    pub const fn merge(self, rhs: Self) -> Self { Self(self.0 | rhs.0) }

    #[inline]
    pub const fn swap_rails(self) -> Self {
        Self(((self.0 & 0b01) << 1) | ((self.0 >> 1) & 0b01))
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub struct Val4SealMask(pub u8);

impl Val4SealMask {
    pub const PASS:             Self = Self(0b1001);
    pub const TWIST:            Self = Self(0b0110);
    pub const DIAGONAL_SYM:     Self = Self(0b1111);
    pub const CONFINE_ELECTRIC: Self = Self(0b0000);

    #[inline]
    pub const fn apply(self, v: Val4) -> Val4 {
        let p = v.0 & 1;
        let n = (v.0 >> 1) & 1;
        let out_p = ((self.0 & 1) & p) | (((self.0 >> 1) & 1) & n);
        let out_n = (((self.0 >> 2) & 1) & p) | (((self.0 >> 3) & 1) & n);
        Val4(out_p | (out_n << 1))
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Debug, Default)]
pub struct Sector(pub u8);

impl Sector {
    pub const VACUUM: Self = Self(0);

    #[inline]
    pub const fn fuse(self, rhs: Self) -> Self { Self(self.0 ^ rhs.0) }

    #[inline]
    pub const fn swap_fields(self) -> Self {
        Self(((self.0 & 0b0011) << 2) | ((self.0 >> 2) & 0b0011))
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub struct SealLut(pub u64);

impl SealLut {
    pub const fn from_rows(rows: [u8; 4]) -> Self {
        let mut lut = 0u64;
        let mut s = 0u8;
        while s < 16 {
            let mut out = 0u8;
            let mut r = 0;
            while r < 4 {
                let dot = ((rows[r] & s).count_ones() as u8) & 1;
                out |= dot << r;
                r += 1;
            }
            lut |= (out as u64) << ((s as u32) << 2);
            s += 1;
        }
        Self(lut)
    }

    pub const COHERENT_RANK4: Self = Self::from_rows([0x1, 0x2, 0x4, 0x8]);
    pub const DIAGONAL_MARKOV_RANK3: Self = Self::from_rows([0x5, 0x2, 0x0, 0x8]);
    pub const LAGRANGIAN_FOLD_RANK2: Self = Self::from_rows([0x5, 0xA, 0x0, 0x0]);

    #[inline]
    pub const fn project(self, s: Sector) -> Sector {
        Sector(((self.0 >> ((s.0 as u32) << 2)) & 0xF) as u8)
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum PortDir { In, Out }

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Polarity { Untwisted, Twisted }

pub struct BoundaryPort {
    pub dir: PortDir,
    pub inner_val: Val4,
    pub inner_sector: Sector,
    pub outer_val: Val4,
    pub outer_sector: Sector,
    pub inner_seam_hook: Option<u32>,
    pub outer_dependent_seams: Vec<u32>,
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Endpoint {
    SelfInner { port: u32 },
    ChildOuter { child: u32, port: u32 },
}

pub struct Seam {
    pub src: Endpoint,
    pub dst: Endpoint,
    pub polarity: Polarity,
    pub seen_sector: Sector,
}

pub struct Capsule {
    pub seal: SealLut,
    pub val_mask: Val4SealMask,
    pub ports: Vec<BoundaryPort>,
    pub interior: Vec<Capsule>,
    pub seams: Vec<Seam>,
    pub child_out_hooks: Vec<Vec<Vec<u32>>>,
    wake_queue: VecDeque<u32>,
    seam_queued: Vec<bool>,
    active_children: VecDeque<u32>,
    child_queued: Vec<bool>,
}

impl Capsule {
    pub fn net_screened_flux(&self) -> Sector {
        self.ports.iter().fold(Sector::VACUUM, |acc, p| {
            acc.fuse(self.seal.project(p.inner_sector))
        })
    }

    #[inline]
    fn enqueue_seam(&mut self, seam_idx: u32) {
        let i = seam_idx as usize;
        if !self.seam_queued[i] {
            self.seam_queued[i] = true;
            self.wake_queue.push_back(seam_idx);
        }
    }

    #[inline]
    fn enqueue_child(&mut self, child_idx: u32) {
        let i = child_idx as usize;
        if !self.child_queued[i] {
            self.child_queued[i] = true;
            self.active_children.push_back(child_idx);
        }
    }

    pub fn inject_outer_port(&mut self, port_idx: u32, val: Val4, delta_sec: Sector) -> bool {
        let p = &mut self.ports[port_idx as usize];
        debug_assert_eq!(p.dir, PortDir::In);

        p.outer_val = p.outer_val.merge(val);
        p.outer_sector = p.outer_sector.fuse(delta_sec);

        let next_in_val = p.inner_val.merge(self.val_mask.apply(p.outer_val));
        let next_in_sec = p.inner_sector.fuse(self.seal.project(delta_sec));

        if next_in_val != p.inner_val || next_in_sec != p.inner_sector {
            p.inner_val = next_in_val;
            p.inner_sector = next_in_sec;
            let single = p.inner_seam_hook;
            let fanout = p.outer_dependent_seams.clone();
            if let Some(s) = single { self.enqueue_seam(s); }
            for s in fanout { self.enqueue_seam(s); }
            return true;
        }
        false
    }

    pub fn relax_until_quiescent(&mut self) -> Vec<u32> {
        let mut advanced_out_ports = Vec::new();

        while !self.active_children.is_empty() || !self.wake_queue.is_empty() {
            while let Some(c_idx) = self.active_children.pop_front() {
                let c = c_idx as usize;
                self.child_queued[c] = false;
                let emitted_ports = self.interior[c].relax_until_quiescent();
                for p_out in emitted_ports {
                    let hooks = self.child_out_hooks[c][p_out as usize].clone();
                    for seam_idx in hooks {
                        self.enqueue_seam(seam_idx);
                    }
                }
            }

            while let Some(s_idx) = self.wake_queue.pop_front() {
                let si = s_idx as usize;
                self.seam_queued[si] = false;

                let (src, dst, pol, seen) = {
                    let seam = &self.seams[si];
                    (seam.src, seam.dst, seam.polarity, seam.seen_sector)
                };

                let (raw_val, raw_sec) = match src {
                    Endpoint::SelfInner { port } => {
                        let p = &self.ports[port as usize];
                        (p.inner_val, p.inner_sector)
                    }
                    Endpoint::ChildOuter { child, port } => {
                        let p = &self.interior[child as usize].ports[port as usize];
                        (p.outer_val, p.outer_sector)
                    }
                };

                let (tx_val, tx_sec) = match pol {
                    Polarity::Untwisted => (raw_val, raw_sec),
                    Polarity::Twisted   => (raw_val.swap_rails(), raw_sec.swap_fields()),
                };

                let delta_sec = tx_sec.fuse(seen);
                self.seams[si].seen_sector = tx_sec;

                match dst {
                    Endpoint::SelfInner { port } => {
                        let p = &mut self.ports[port as usize];
                        debug_assert_eq!(p.dir, PortDir::Out);
                        p.inner_val = p.inner_val.merge(tx_val);
                        p.inner_sector = p.inner_sector.fuse(delta_sec);

                        let next_out_val = self.val_mask.apply(p.inner_val);
                        let next_out_sec = self.seal.project(p.inner_sector);
                        if next_out_val != p.outer_val || next_out_sec != p.outer_sector {
                            p.outer_val = next_out_val;
                            p.outer_sector = next_out_sec;
                            if !advanced_out_ports.contains(&port) {
                                advanced_out_ports.push(port);
                            }
                        }
                    }
                    Endpoint::ChildOuter { child, port } => {
                        if self.interior[child as usize].inject_outer_port(port, tx_val, delta_sec) {
                            self.enqueue_child(child);
                        }
                    }
                }
            }
        }
        advanced_out_ports
    }
}

fn main() {
    assert_eq!(SealLut::COHERENT_RANK4.project(Sector(0b1101)), Sector(0b1101));
    assert_eq!(SealLut::DIAGONAL_MARKOV_RANK3.project(Sector(0b0101)), Sector(0));
    assert_eq!(SealLut::LAGRANGIAN_FOLD_RANK2.project(Sector(0b1010)), Sector(0));
    println!("RUST_OK");
}
