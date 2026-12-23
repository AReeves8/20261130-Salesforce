List<Account> accounts = [SELECT Id FROM Account LIMIT 1];

Case newCase = new Case(
    AccountId = accounts[0].Id,
    Type = 'Mechanical',
    Subject = 'Kitchen Sink Broken',
    Status = 'Closed'
);
    
insert newCase;

newCase.Status = 'New';

update newCase;