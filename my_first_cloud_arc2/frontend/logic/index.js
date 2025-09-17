// API Gateway base URL
const apiBase = "__API_BASE_URL__";

// Form submission handler
document.getElementById("contactForm").addEventListener("submit", async (e) => {
    e.preventDefault()
    const formData = new FormData(e.target)
    const finalData = Object.fromEntries(formData.entries())


    try {
        // Sending to API
        const res = await fetch(`${apiBase}/contact`, {
            method: 'POST',
            mode: 'cors',
            body: JSON.stringify(finalData)
        });

        if (!res.ok) {
            throw new Error(`HTTP error! status: ${res.status}`)
        }

        // Processing and showing response
        const result = await res.json();
        alert(result.message || result.error || "Done!")

        // Refreshing
        e.target.reset()
        await loadMessages()
    } catch (error) {
        console.error("Error submitting form:", error)
        alert("Failed to submit form. Please try again.")
    }
});

// Function to show messages
async function loadMessages() {
    try {
        // Retrieving the stored data
        const res = await fetch(`${apiBase}/get`, {
            method: 'GET',
            mode: 'cors'
        });

        if (!res.ok) {
            throw new Error(`HTTP error! status: ${res.status}`)
        }

        const messages = await res.json()
        const ul = document.getElementById("messages")
        ul.innerHTML = ''

        messages.forEach(m => {
            const li = document.createElement('li')
            li.textContent = `${m.name}: ${m.message} (${m.timestamp})`
            ul.appendChild(li)
        });
    } catch (error) {
        console.error("Error loading messages:", error)
        alert("Failed to load messages")
    }
}

loadMessages()