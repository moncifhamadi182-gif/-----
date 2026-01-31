import { contextBridge } from 'electron';

contextBridge.exposeInMainWorld('electron', {
  app: {
    name: 'دليل رمضان اليومي',
    version: '1.0.0',
  },
});
