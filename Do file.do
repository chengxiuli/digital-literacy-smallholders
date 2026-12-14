********* Table 3. Baseline Regression Results.
global controls " Age Gender edu health Per _income Ap_subsidies land_area Ap_assets Ad_service Suburban_area E_service_station "

probit LMA DL i.prov , vce(cluster cID)

probit LMA DL Age Gender edu health i.prov , vce(cluster cID)

probit LMA DL Per _income Ap_subsidies land_area Ap_assets i.prov , vce(cluster cID)

probit LMA DL Ad_service Suburban_area E_service_station i.prov , vce(cluster cID)

probit LMA DL $controls i.prov ,vce(cluster cID)

********* Table 4. Robustness Tests
//
probit LMA DL_1 $controls i.prov,vce(cluster cID)
//
probit Market_integration DL $controls i.prov,vce(cluster cID)
probit Organ_integration DL $controls i.prov,vce(cluster cID)
poisson num_integration DL $controls i.prov,vce(cluster cID)
//
reg LMA DL $controls i.prov,vce(cluster cID)
logit LMA DL $controls i.prov,vce(cluster cID)

*********** Table 5. Endogeneity Treatment.
Reg DL iv $controls i.prov,vce(cluster cID)
ivprobit LMA (DL=IV) $controls i.prov,vce(cluster cID) first

*********** Table 6. Mechanism Analysis.
// PAP
reg PAP DL $controls i.prov,vce(cluster cID)
probit LMA DL PAP $controls i.prov,vce(cluster cID)
capture program drop mediation
program define mediation,rcalss
reg PAP DL $controls i.prov,vce(cluster cID)
scalar a= _b[DL]
probit LMA DL PAP $controls i.prov,vce(cluster cID)
margins, dydx(PAP) post
scalar b=_b[PAP]
return scalar indirect = a*b
end
bootstrap indirect=r(indirect),rep(2000)seed(20261214) cluster(cID):mediation
// STA
probit STA DL $controls i.prov,vce(cluster cID)
probit LMA DL STA $controls i.prov,vce(cluster cID)
capture program drop mediation
program define mediation,rcalss
probit STA DL $controls i.prov,vce(cluster cID)
margins, dydx(DL) post
scalar a= _b[DL]
probit LMA DL STA $controls i.prov,vce(cluster cID)
margins, dydx(STA) post
scalar b=_b[STA]
return scalar indirect = a*b
end
bootstrap indirect=r(indirect),rep(2000)seed(20261214) cluster(cID):mediation

//AAPL
probit AAPL DL $controls i.prov,vce(cluster cID)
probit LMA DL AAPL $controls i.prov,vce(cluster cID)
capture program drop mediation
program define mediation,rcalss
probit AAPL DL $controls i.prov,vce(cluster cID)
margins, dydx(DL) post
scalar a= _b[DL]
probit LMA DL AAPL $controls i.prov,vce(cluster cID)
margins, dydx(AAPL) post
scalar b=_b[AAPL]
return scalar indirect = a*b
end
bootstrap indirect=r(indirect),rep(2000)seed(20261214) cluster(cID):mediation


********* Table 7. Heterogeneity Analysis.
//
probit LMA DL $controls i.prov if Low_edu=1 ,vce(cluster cID) 
probit LMA DL $controls i.prov if high_edu=1 ,vce(cluster cID) 
//
probit LMA DL $controls i.prov if plains =1 ,vce(cluster cID) 
probit LMA DL $controls i.prov if hilly =1 ,vce(cluster cID) 
probit LMA DL $controls i.prov if mountainous =1 ,vce(cluster cID)
//
probit LMA DL $controls i.prov if Low_edu=1 ,vce(cluster cID) 
probit LMA DL $controls i.prov if small_scale =1 ,vce(cluster cID) 
probit LMA DL $controls i.prov if large_scale =1 ,vce(cluster cID) 
