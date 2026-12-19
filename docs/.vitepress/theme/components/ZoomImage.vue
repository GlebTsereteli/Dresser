<script setup lang="ts">
import { ref } from 'vue'
import { withBase } from 'vitepress'

defineProps<{
	src: string
	alt: string
}>()

const dialog = ref<HTMLDialogElement>()
</script>

<template>
	<button class="zoom-button" type="button" :aria-label="`Expand ${alt}`" @click="dialog?.showModal()">
		<img :src="withBase(src)" :alt="alt" />
	</button>
	<dialog ref="dialog" class="zoom-dialog" :aria-label="alt" @click="dialog?.close()">
		<img :src="withBase(src)" :alt="alt" />
	</dialog>
</template>

<style scoped>
.zoom-button {
	display: block;
	width: 100%;
	cursor: pointer;
}
.zoom-button img {
	display: block;
	width: 100%;
	transition: filter 0.2s ease;
}
.zoom-button:hover img {
	filter: brightness(1.15);
}
.zoom-dialog {
	margin: auto;
	padding: 0;
	border: none;
	max-width: 95vw;
	max-height: 95vh;
	background: none;
	cursor: pointer;
	opacity: 0;
	transform: scale(0.94);
	transition: opacity 0.25s ease, transform 0.25s ease, overlay 0.25s allow-discrete, display 0.25s allow-discrete;
}
.zoom-dialog[open] {
	opacity: 1;
	transform: none;
}
.zoom-dialog img {
	display: block;
	max-width: 95vw;
	max-height: 95vh;
	border-radius: 8px;
}
.zoom-dialog::backdrop {
	background: rgba(0, 0, 0, 0.8);
	cursor: pointer;
	opacity: 0;
	transition: opacity 0.25s ease, overlay 0.25s allow-discrete, display 0.25s allow-discrete;
}
.zoom-dialog[open]::backdrop {
	opacity: 1;
}
@starting-style {
	.zoom-dialog[open] {
		opacity: 0;
		transform: scale(0.94);
	}
	.zoom-dialog[open]::backdrop {
		opacity: 0;
	}
}
</style>
