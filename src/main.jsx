import {StrictMode} from 'react'
import {createRoot} from 'react-dom/client'
import SortingVisualizer from './SortingVisualizer.jsx'


createRoot(document.getElementById('root')).render(
    <StrictMode>
        <SortingVisualizer/>
    </StrictMode>,
)