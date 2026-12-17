<script setup lang="ts">
import { ref } from 'vue'
import heroImg from '../assets/hero.png'
import viteLogo from '../assets/vite.svg'
import vueLogo from '../assets/vue.svg'

const count = ref(0)
const inc = () => {
    count.value++;
}
</script>

<template>
    <header>
        <h1>Sous</h1>
        <div>
            <button>Login</button>
        </div>
    </header>
</template>

<style scoped>
header {
    display: flex;
    flex-direction: row;
    align-items: center;
    background: var(--section);
    padding: 20px;
    margin: 0px 20px;
    border-radius: 0px 0px 20px 20px;

    >h1 {
        flex: 1;
        color: white;
    }
    >div {
        display: flex;
        flex-direction: row;
        gap: 10px;
        align-items: center;
    }
}
</style>
