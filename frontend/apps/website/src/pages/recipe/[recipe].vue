<script setup lang="ts">
import { ref } from 'vue';
import { useRoute } from 'vue-router'
import Navbar from '../../components/Navbar.vue'

const route = useRoute()

const slug = route.params.recipe as string

const ingredients = ref([
    {label: "Chocolate Chips", unit: 'mL', quantity: '284'},
    {label: "Flour", unit: 'mL', quantity: '284'},
    {label: "Sugar", unit: 'cup', quantity: '1'},
    {label: "Egg", unit: '', quantity: '1 Large'},
])

const directions = ref([
    "Add %1 and %2 to large mixing bowl"
])

const createIngrediant = (ing) => `${ing.quantity} ${ing.unit} of ${ing.label}`

const createDirection = (step) => {
    const regex = /%([0-9]+)/gm;
    let match;

    while ((match = regex.exec(step)) !== null) {
        step = step.replace(match[0], createIngrediant(ingredients.value[parseInt(match[1])]))
    }
    return step;
}
</script>

<template>
    <Navbar />
    <main>
        <h1>{{slug}}</h1>
        <h1>Ingredients</h1>
        <ul>
            <li v-for="ing in ingredients">{{createIngrediant(ing)}}</li>
        </ul>
        <h1>Directions</h1>
        <ol>
            <li v-for="step in directions">{{ createDirection(step) }}</li>
        </ol>
    </main>
</template>
