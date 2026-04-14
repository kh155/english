// Mock Data for Transactions
const transactions = [
    { id: 'TX-98234', cnic: '35202-092***-1', pump: 'PUMP-LHR-04', vol: 3.5, status: 'approved' },
    { id: 'TX-98235', cnic: '31102-142***-5', pump: 'PUMP-ISB-12', vol: 2.0, status: 'approved' },
    { id: 'TX-98236', cnic: '38201-992***-7', pump: 'PUMP-KHI-01', vol: 50.0, status: 'flagged' },
    { id: 'TX-98237', cnic: '35201-112***-2', pump: 'PUMP-LHR-04', vol: 1.5, status: 'approved' },
];

function renderTransactions() {
    const tbody = document.getElementById('tx-tbody');
    tbody.innerHTML = '';
    
    transactions.forEach(tx => {
        const tr = document.createElement('tr');
        tr.innerHTML = `
            <td><strong>${tx.id}</strong></td>
            <td>${tx.cnic}</td>
            <td>${tx.pump}</td>
            <td>${tx.vol.toFixed(1)} L</td>
            <td><span class="status ${tx.status}">${tx.status.toUpperCase()}</span></td>
        `;
        tbody.appendChild(tr);
    });
}

function updatePolicy(id, change) {
    const inputId = id === 'discount' ? 'discount-val' : `${id}-limit`;
    const inputElem = document.getElementById(inputId);
    let val = parseInt(inputElem.value);
    
    val += change;
    if (val < 0) val = 0; // Prevent negative
    
    inputElem.value = val;
}

function applyPolicies() {
    const btn = document.querySelector('.action-btn');
    btn.innerHTML = 'Syncing...';
    btn.style.opacity = '0.7';
    
    setTimeout(() => {
        btn.innerHTML = '<ion-icon name="checkmark-circle"></ion-icon> Policies Synced Database';
        btn.style.opacity = '1';
        btn.style.background = 'var(--accent-primary)';
        btn.style.color = 'white';
        
        setTimeout(() => {
            btn.innerHTML = 'Apply Global Changes';
            btn.style.background = 'transparent';
            btn.style.color = 'var(--accent-primary)';
        }, 3000);
    }, 1500);
}

// Initial Render
document.addEventListener('DOMContentLoaded', () => {
    renderTransactions();
    
    // Simulate real-time incoming transactions
    setInterval(() => {
        const statuses = ['approved', 'approved', 'approved', 'flagged'];
        const randomStatus = statuses[Math.floor(Math.random() * statuses.length)];
        const newTx = {
            id: 'TX-' + Math.floor(10000 + Math.random() * 90000),
            cnic: '35202-' + Math.floor(100 + Math.random() * 900) + '***-1',
            pump: 'PUMP-LHR-' + Math.floor(10 + Math.random() * 90),
            vol: (Math.random() * 10).toFixed(1),
            status: randomStatus
        };
        
        transactions.unshift(newTx);
        if (transactions.length > 6) transactions.pop();
        renderTransactions();
    }, 4500);
});
