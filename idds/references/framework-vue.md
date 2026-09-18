# IDDS Vue Component Library Guide (`@idds/vue`)

`@idds/vue` is the official Vue 3 component implementation for the INA Digital Design System.

---

## 1. Installation & Setup

```bash
npm install @idds/vue
```

### Global Stylesheet Registration
Import the CSS stylesheet once at your application's root entry (`main.ts` or `App.vue`):

```typescript
import { createApp } from 'vue';
import App from './App.vue';
import '@idds/vue/index.css';

const app = createApp(App);
app.mount('#app');
```

---

## 2. Component Usage Patterns (Vue 3 `<script setup>`)

### Button & ButtonGroup
```vue
<script setup lang="ts">
import { Button, ButtonGroup } from '@idds/vue';
</script>

<template>
  <Button
    variant="primary" // 'primary' | 'secondary' | 'tertiary' | 'link' | 'custom'
    size="md"          // 'sm' | 'md' | 'lg' | 'xl' | '2xl'
    :loading="false"
    :disabled="false"
    @click="handleClick"
  >
    <template #icon-left>
      <i class="ti ti-plus" />
    </template>
    Tambah Pegawai
  </Button>

  <ButtonGroup>
    <Button variant="secondary">Batal</Button>
    <Button variant="primary">Kirim</Button>
  </ButtonGroup>
</template>
```

### Form Inputs with `v-model`
```vue
<script setup lang="ts">
import { ref } from 'vue';
import { TextField, Checkbox, Toggle, SelectDropdown } from '@idds/vue';

const nip = ref('');
const isTermsChecked = ref(false);
const isNotifEnabled = ref(true);
const selectedInstansi = ref('');

const instansiOptions = [
  { label: 'Kementerian PANRB', value: 'panrb' },
  { label: 'BKN', value: 'bkn' },
  { label: 'LAN RI', value: 'lan' },
];
</script>

<template>
  <!-- Text input with validation and clear button -->
  <TextField
    v-model="nip"
    label="NIP (Nomor Induk Pegawai)"
    placeholder="18 digit angka"
    :status="nip.length > 0 && nip.length < 18 ? 'error' : 'neutral'"
    :errorMessage="nip.length > 0 && nip.length < 18 ? 'NIP harus berjumlah 18 digit' : ''"
    showClearButton
  />

  <!-- Dropdown -->
  <SelectDropdown
    v-model="selectedInstansi"
    :options="instansiOptions"
    placeholder="Pilih Instansi"
    searchable
  />

  <!-- Checkbox & Toggle -->
  <Checkbox v-model="isTermsChecked" label="Saya menyetujui pernyataan data benar" />
  <Toggle v-model="isNotifEnabled" label="Terima pembaruan berkas" />
</template>
```

### Modals (`Modal`)
```vue
<script setup lang="ts">
import { ref } from 'vue';
import { Modal, Button, ButtonGroup } from '@idds/vue';

const isModalVisible = ref(false);

const confirmDelete = () => {
  // Delete action logic
  isModalVisible.value = false;
};
</script>

<template>
  <Button variant="danger" @click="isModalVisible = true">Hapus Berkas</Button>

  <Modal
    v-model="isModalVisible"
    title="Konfirmasi Penghapusan"
    size="md"
  >
    <p>Apakah Anda yakin ingin menghapus berkas SK ini?</p>

    <template #footer>
      <ButtonGroup>
        <Button variant="secondary" @click="isModalVisible = false">Batal</Button>
        <Button variant="danger" @click="confirmDelete">Hapus</Button>
      </ButtonGroup>
    </template>
  </Modal>
</template>
```

### Date Picker (`DatePicker`)
```vue
<script setup lang="ts">
import { ref } from 'vue';
import { DatePicker } from '@idds/vue';

const selectedDate = ref<Date | null>(null);
</script>

<template>
  <DatePicker
    v-model="selectedDate"
    mode="single" // 'single' | 'range' | 'multiple'
    placeholder="Pilih tanggal lahir"
  />
</template>
```

### Toasts & Notifications
Wrap your application once with `<ToastProvider>`:
```vue
<!-- App.vue -->
<script setup lang="ts">
import { ToastProvider } from '@idds/vue';
import MainDashboard from './components/MainDashboard.vue';
</script>

<template>
  <ToastProvider>
    <MainDashboard />
  </ToastProvider>
</template>
```

Trigger toasts inside any child component:
```vue
<script setup lang="ts">
import { useToast, Button } from '@idds/vue';

const { toast } = useToast();

const showSuccess = () => {
  toast({
    state: 'positive',
    title: 'Sukses',
    description: 'Data berhasil diperbarui',
  });
};
</script>

<template>
  <Button variant="primary" @click="showSuccess">Simpan Perubahan</Button>
</template>
```
