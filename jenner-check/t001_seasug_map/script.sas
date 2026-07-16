data us;
  set mapsgfk.us;
  polygon=catx('-',ID,Segment);
  select(statecode);
    when('PA','NJ','DE','NY','CT','RI','MA','NH','VT','ME') org='SEASUG';
    when('MS','AL','FL','GA','SC','NC','TN','KY','WV','VA','MD','DC') org='SESUG';
    otherwise org='Other';
  end;
run;

ods listing image_dpi=300 gpath='./output';
ods graphics / reset noborder imagename='SESUG';
proc sgplot data=us noautolegend noborder;
  styleattrs datacontrastcolors=(black white) datacolors=(cx003399 white) ;
  polygon x=x y=y id=polygon /  fill outline group=org;
  xaxis display=none;
  yaxis display=none;
  where org ne 'Other';
run;

ods listing image_dpi=300 gpath='./output';
ods graphics / reset noborder imagename='SEASUG';
proc sgplot data=us noautolegend noborder;
  styleattrs datacontrastcolors=(black) datacolors=(cx003399) ;
  polygon x=x y=y id=polygon /  fill outline group=org dataskin=crisp;
  xaxis display=none;
  yaxis display=none;
  where org ne 'Other';
run;

proc print data=us;
run;
