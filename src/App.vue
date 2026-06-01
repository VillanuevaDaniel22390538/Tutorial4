<script setup>
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
  <header>
    <h1>Unbored</h1>
    <div class="student-info">
      <p><strong>Alumno:</strong> Daniel Donaldo Villanueva Canul</p>
      <p><strong>No. Control:</strong> 22390538</p>
      <p><strong>Institución:</strong> Instituto Tecnológico de Chetumal</p>
    </div>
    <nav>
      <RouterLink to="/" class="link"><button>Home</button></RouterLink>
      <RouterLink to="/about" class="link"><button>About</button></RouterLink>
    </nav>
  </header>

  <RouterView />
</template>

<style lang="scss" scoped>
header {
  padding: 1rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #f8f9fa;
  border-bottom: 1px solid #e9ecef;
  flex-wrap: wrap;
}

.student-info {
  text-align: center;
  font-size: 0.9rem;
  p {
    margin: 0;
  }
}

nav {
  display: flex;
  gap: 1rem;

  .link {
    text-decoration: none;
    color: inherit;

    button {
      border: none;
      padding: 0.5rem 1rem;
      background-color: transparent;
      font-family: 'Montserrat', sans-serif;
      font-size: 1rem;
      font-weight: bold;
      color: #333;
      border-radius: 8px;
      cursor: pointer;
      transition: all 0.3s ease;
    }
  }
}

@media (max-width: 768px) {
  header {
    flex-direction: column;
    gap: 1rem;
    text-align: center;
  }
}
</style>