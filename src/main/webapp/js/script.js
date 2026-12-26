// =====================================================================
// FoodieHub - Simple Helper JavaScript
// =====================================================================

// Closes an alert message banner when the user clicks the X button
function closeAlert(button) {
    var alertBox = button.parentElement;
    if (alertBox) {
        alertBox.style.display = "none";
    }
}

// Live preview for food image inside Admin Add/Edit Food form
function updateImagePreview(contextPath) {
    var input = document.getElementById("imageUrl");
    var preview = document.getElementById("foodImagePreview");
    if (!input || !preview) {
        return;
    }

    var value = input.value.trim();
    if (value === "") {
        preview.src = contextPath + "/images/default-food.svg";
    } else if (value.startsWith("http://") || value.startsWith("https://")) {
        preview.src = value;
    } else if (value.startsWith("/")) {
        preview.src = contextPath + value;
    } else {
        preview.src = contextPath + "/" + value;
    }
}

// Sets a built-in image path when the admin picks a sample image dropdown
function pickSampleImage(selectElement, contextPath) {
    var input = document.getElementById("imageUrl");
    if (input && selectElement.value !== "") {
        input.value = selectElement.value;
        updateImagePreview(contextPath);
    }
}

// Confirmation popup before deleting a food item
function confirmDelete(foodName) {
    return confirm("Are you sure you want to delete '" + foodName + "'?");
}

// Automatically hide success banners after 4 seconds for a cleaner UX
window.addEventListener("DOMContentLoaded", function () {
    var successAlert = document.querySelector(".alert-success");
    if (successAlert) {
        setTimeout(function () {
            successAlert.style.display = "none";
        }, 4000);
    }
});
