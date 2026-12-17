<script setup>
    import { ref } from 'vue';
    import Navbar from "../components/Navbar.vue";

    const isLoggedIn = ref(false);
</script>
<template>
    <Navbar />
    <main v-if="isLoggedIn">
        <h1>Welcome back {{ name }}</h1>
        <p>What would you like to do?</p>
    </main>
    <main v-else>
        <h1>Sous</h1>
        <h2>The no-nonsense recipe viewer</h2>
        <p>
            Create your own private recipe collection, without all the preamble from existing sites. 
            <ul>
                <li>Scale the recipe to the ingrediants you have on hand</li>
                <li>See accurate ingrediant amounts in directions</li>
                <li>Send instructions to dedicated device</li>
                <li>Step by step guide with our PWA or native application</li>
            </ul>
        </p>
    </main>
</template>
