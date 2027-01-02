import Obelisk.Primitives
import Obelisk.Geometry
import Obelisk.ThreeOrders
import Obelisk.ScaleGauge
import ObeliskV6.Forms.Traceless
import ObeliskV6.Forms.SharedPort
import ObeliskV6.Forms.SignedCycle
import ObeliskV6.Forms.LagrangianPorts
import ObeliskV6.Bridges.ChartForced
import ObeliskV6.Bridges.FormBoundary
import ObeliskV6.Bridges.ConeSign
import ObeliskV6.Bridges.NappeSpinLift
import ObeliskV6.Bridges.PortTransport

#print axioms Obelisk.isCell_nonempty
#print axioms Obelisk.lateralInterface_nonempty
#print axioms Obelisk.isCell_iff_inCellDomain
#print axioms Obelisk.departure_eq_zero_iff
#print axioms Obelisk.ThreeOrders.cell_iff
#print axioms Obelisk.ThreeOrders.interface_iff
#print axioms Obelisk.ScaleGauge.contraction_invariant_is_cone
#print axioms Obelisk.ScaleGauge.contraction_invariant_at_A
#print axioms Obelisk.ScaleGauge.cone_is_contraction_invariant
#print axioms ObeliskV6.Forms.Traceless.sq_coords
#print axioms ObeliskV6.Forms.Traceless.killing_eq
#print axioms ObeliskV6.Forms.Traceless.exterior_two_ports
#print axioms ObeliskV6.Forms.Traceless.boundary_square
#print axioms ObeliskV6.Forms.Traceless.interior_no_port
#print axioms ObeliskV6.Forms.SharedPort.shares_one_iff
#print axioms ObeliskV6.Forms.SharedPort.shared_port_is_kernel
#print axioms ObeliskV6.Forms.SharedPort.boundary_iff_commutator
#print axioms ObeliskV6.Forms.SignedCycle.square_saturated
#print axioms ObeliskV6.Forms.LagrangianPorts.lagrangian_iff_square
#print axioms ObeliskV6.Bridges.ChartForced.chart_forced
#print axioms ObeliskV6.Bridges.ChartForced.chart_works
#print axioms ObeliskV6.Bridges.ChartForced.boost_witness
#print axioms ObeliskV6.Bridges.ChartForced.curved_witness
#print axioms ObeliskV6.Bridges.FormBoundary.interior_iff
#print axioms ObeliskV6.Bridges.FormBoundary.interface_iff
#print axioms ObeliskV6.Bridges.FormBoundary.exterior_iff
#print axioms ObeliskV6.Bridges.FormBoundary.inCone_iff
#print axioms ObeliskV6.Bridges.ConeSign.real_pair_disc
#print axioms ObeliskV6.Bridges.ConeSign.conj_pair_disc
#print axioms ObeliskV6.Bridges.ConeSign.ordering_line
#print axioms ObeliskV6.Bridges.ConeSign.quaternion_lift
#print axioms ObeliskV6.Bridges.NappeSpinLift.omega_sq
#print axioms ObeliskV6.Bridges.NappeSpinLift.omega_conjugates_tangent
#print axioms ObeliskV6.Bridges.NappeSpinLift.liftMap_injective
#print axioms ObeliskV6.Bridges.NappeSpinLift.conjugation_matches_nappe
#print axioms ObeliskV6.Bridges.PortTransport.transport_forced
#print axioms ObeliskV6.Bridges.PortTransport.star_flat
#print axioms ObeliskV6.Bridges.PortTransport.triangle_sq
#print axioms ObeliskV6.Bridges.PortTransport.square_flat_iff
