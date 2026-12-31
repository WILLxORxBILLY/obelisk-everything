"""Differentiable, batched star acquisition at each spatial site. Input channels last."""
import torch

def acquire(u,v):
    # One read at the selected source per operand, followed by the star.
    # The pivot-pivot entry is computed as a zero lane for rectangular batching.
    p=u.abs().argmax(dim=-1,keepdim=True)
    a=u.gather(-1,p)
    b=v.gather(-1,p)
    return a,v*a-u*b

def recover(u,record):
    """No v argument. Reconstruct the orthogonal residual, wedge energy and optionally any pair."""
    a,z=record
    active=a!=0
    safe=torch.where(active,a,torch.ones_like(a))
    r=z/safe
    n2=u.square().sum(-1,keepdim=True)
    residual=r-u*((u*r).sum(-1,keepdim=True)/torch.where(active,n2,torch.ones_like(n2)))
    energy=n2*residual.square().sum(-1,keepdim=True)
    return residual,energy

def pair(u,record,i,j):
    a,z=record
    return (u[...,i]*z[...,j]-u[...,j]*z[...,i])/torch.where(a!=0,a,torch.ones_like(a)).squeeze(-1)
