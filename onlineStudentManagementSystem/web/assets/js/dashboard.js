// Dashboard specific JavaScript

document.addEventListener('DOMContentLoaded', function() {
    console.log('Dashboard loaded');
    
    // Update welcome message based on time
    const hour = new Date().getHours();
    let greeting;
    
    if (hour < 12) greeting = "Good Morning";
    else if (hour < 18) greeting = "Good Afternoon";
    else greeting = "Good Evening";
    
    const welcomeElement = document.querySelector('.welcome-message h1');
    if (welcomeElement) {
        const userName = welcomeElement.textContent.split(', ')[1] || '';
        welcomeElement.textContent = greeting + ', ' + userName;
    }
    
    // Chart.js integration
    if (typeof Chart !== 'undefined') {
        // Student enrollment chart
        const enrollmentCtx = document.getElementById('enrollmentChart');
        if (enrollmentCtx) {
            new Chart(enrollmentCtx.getContext('2d'), {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                    datasets: [{
                        label: 'New Students',
                        data: [65, 59, 80, 81, 56, 55],
                        borderColor: '#4CAF50',
                        backgroundColor: 'rgba(76, 175, 80, 0.1)',
                        borderWidth: 3,
                        fill: true,
                        tension: 0.4
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: { display: false }
                    }
                }
            });
        }
        
        // Course distribution chart
        const courseCtx = document.getElementById('courseChart');
        if (courseCtx) {
            new Chart(courseCtx.getContext('2d'), {
                type: 'doughnut',
                data: {
                    labels: ['Computer Science', 'IT', 'Engineering', 'Business', 'Others'],
                    datasets: [{
                        data: [30, 25, 20, 15, 10],
                        backgroundColor: ['#4CAF50', '#2196F3', '#FF9800', '#9C27B0', '#F44336'],
                        borderWidth: 2,
                        borderColor: 'white'
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: { position: 'bottom' }
                    },
                    cutout: '70%'
                }
            });
        }
    }
    
    // Update real-time stats
    function updateStats() {
        // Simulate updating stats
        const statCards = document.querySelectorAll('.stat-card');
        statCards.forEach(card => {
            const valueElement = card.querySelector('.stat-value');
            if (valueElement) {
                const currentValue = parseInt(valueElement.textContent);
                if (!isNaN(currentValue)) {
                    // Add random small variation
                    const change = Math.floor(Math.random() * 5) - 2;
                    const newValue = Math.max(0, currentValue + change);
                    valueElement.textContent = newValue;
                }
            }
        });
    }
    
    // Update stats every minute
    setInterval(updateStats, 60000);
    
    // Activity notification
    const activityItems = document.querySelectorAll('.activity-item');
    activityItems.forEach((item, index) => {
        if (index === 0) {
            item.style.animation = 'highlight 2s';
        }
    });
});