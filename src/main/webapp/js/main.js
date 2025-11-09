"use strict";

document.addEventListener('DOMContentLoaded', () => {

    const form = document.getElementById('data-form');
    const yInput = document.getElementById('y-input');
    const xRadios = document.querySelectorAll('input[name="x"]');
    const errorContainer = document.getElementById('error-container');
    const canvas = document.getElementById('graph');
    const ctx = canvas.getContext('2d');
    const clearHistoryButton = document.getElementById('clear-history-button');

    let currentR = null;

    function showError(message) {
        errorContainer.innerHTML = message;
        errorContainer.classList.add('visible');
    }

    function hideError() {
        errorContainer.classList.remove('visible');
    }

    document.querySelectorAll('input[name="r"]').forEach(radio => {
        radio.addEventListener('change', () => {
            currentR = parseFloat(radio.value);
            drawGraph();
        });
    });

    const initiallyCheckedR = document.querySelector('input[name="r"]:checked');
    if (initiallyCheckedR) {
        currentR = parseFloat(initiallyCheckedR.value);
    }

    form.addEventListener('input', () => {
        hideError();
    });

    form.addEventListener('submit', (e) => {
        if (!validateForm()) {
            e.preventDefault();
        }
    });

    form.addEventListener('reset', () => {
       hideError();
       setTimeout(() => {
           document.querySelector('input[name="x"][value="0"]').checked = true;
           document.querySelector('input[name="r"][value="1"]').checked = true;
           currentR = 1;
           drawGraph();
       }, 0);
    });

    clearHistoryButton.addEventListener('click', () => {
        window.location.href = CONTEXT_PATH + '/controller?clear=true';
    });

    canvas.addEventListener('click', (event) => {
        if (currentR === null) {
            showError("Please select an R value before clicking the graph.");
            return;
        }
        hideError();

        const rect = canvas.getBoundingClientRect();
        const x_pixel = event.clientX - rect.left;
        const y_pixel = event.clientY - rect.top;

        const w = canvas.width;
        const cx = w / 2;
        const cy = w / 2;
        const r_pixels = 100;

        const x_math = (x_pixel - cx) / r_pixels * currentR;
        const y_math = (cy - y_pixel) / r_pixels * currentR;

        let closestXRadio = null;
        let minDistance = Infinity;
        xRadios.forEach(radio => {
            const radioValue = parseFloat(radio.value);
            const distance = Math.abs(x_math - radioValue);
            if (distance < minDistance) {
                minDistance = distance;
                closestXRadio = radio;
            }
        });

        if (closestXRadio) {
            closestXRadio.checked = true;
        }

        yInput.value = y_math.toFixed(5);

        if (validateForm()) {
            form.submit();
        }
    });

    function validateForm() {
        hideError();
        let errors = [];
        const selectedX = document.querySelector('input[name="x"]:checked');
        const rValue = currentR;

        if (!selectedX) {
            errors.push("Select a value for X.");
        }

        if (!rValue) {
            errors.push("Select a value for R.");
        }

        const yValueStr = yInput.value.trim();
        if (yValueStr === "") {
            errors.push("Input a value for Y.");
        } else {
            const yNormalized = yValueStr.replace(',', '.');
            if (!/^-?\d+(\.\d{1,15})?$/.test(yNormalized)) {
                errors.push("Y must be a number with up to 15 decimal places.");
            } else {
                const yValue = parseFloat(yNormalized);
                if (isNaN(yValue) || yValue <= -5 || yValue >= 3) {
                    errors.push("Y value must be in the range (-5 ... 3).");
                }
            }
        }

        if (errors.length > 0) {
            showError(errors.join('<br>'));
            return false;
        }
        return true;
    }

    function drawGraph() {
        const w = canvas.width, h = canvas.height;
        const cx = w / 2, cy = h / 2;
        const r_pixels = 100;

        ctx.clearRect(0, 0, w, h);
        ctx.fillStyle = 'rgba(51, 153, 255, 0.5)';

        ctx.beginPath(); ctx.moveTo(cx, cy); ctx.arc(cx, cy, r_pixels, -Math.PI / 2, 0); ctx.closePath(); ctx.fill();
        ctx.beginPath(); ctx.moveTo(cx, cy); ctx.lineTo(cx, cy - r_pixels / 2); ctx.lineTo(cx - r_pixels, cy); ctx.closePath(); ctx.fill();
        ctx.fillRect(cx, cy, r_pixels / 2, r_pixels);

        ctx.strokeStyle = '#f0f0f0';
        ctx.lineWidth = 2;
        ctx.beginPath(); ctx.moveTo(0, cy); ctx.lineTo(w, cy); ctx.moveTo(cx, 0); ctx.lineTo(cx, h); ctx.stroke();

        ctx.fillStyle = '#f0f0f0';
        ctx.font = '12px monospace';
        if (currentR) {
            const labels = [-currentR, -currentR / 2, currentR / 2, currentR];
            const pixelPositions = [-r_pixels, -r_pixels / 2, r_pixels / 2, r_pixels];
            labels.forEach((label, i) => {
                ctx.fillText(label.toFixed(1), cx + pixelPositions[i] - 10, cy + 15);
                ctx.fillText(label.toFixed(1), cx - 25, cy - pixelPositions[i] + 5);
            });
        }

        if (currentR && historyPoints) {
            historyPoints.forEach(point => {
                const p_x = (point.x / currentR * r_pixels) + cx;
                const p_y = cy - (point.y / currentR * r_pixels);

                ctx.beginPath();
                ctx.arc(p_x, p_y, 4, 0, 2 * Math.PI);
                ctx.fillStyle = point.hit ? '#00ff00' : '#ff0000';
                ctx.fill();
            });
        }
    }

    drawGraph();
});