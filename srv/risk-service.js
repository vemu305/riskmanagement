module.exports = (srv) => {

  srv.after('READ', 'Risks', (data) => {

    const setCriticality = (r) => {
      if (r.prio_code === 'H') r.criticality = 3; // High
      else if (r.prio_code === 'M') r.criticality = 2; // Medium
      else r.criticality = 1; // Low
    };

    if (Array.isArray(data)) data.forEach(setCriticality);
    else if (data) setCriticality(data);

  });

};