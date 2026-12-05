"
The Spec2 backend #TouchBar. Select it with `SpApplication useBackend: #TouchBar`. A SpApplication has one backend, so the presenters of a Touch Bar need an application of their own.
"
Class {
	#name : 'BackendTouchBarRudesheim',
	#superclass : 'SpApplicationBackend',
	#category : 'Rudesheim-TouchBar-Private-Backend',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Backend'
}

{ #category : 'accessing' }
BackendTouchBarRudesheim class >> backendName [
	^ #TouchBar.
]

{ #category : 'accessing' }
BackendTouchBarRudesheim >> adapterBindingsClass [
	^ Rudesheim TouchBar AdapterBindings.
]

{ #category : 'accessing' }
BackendTouchBarRudesheim >> defaultConfigurationFor: anApplicationSpApplication [
	^ Rudesheim TouchBar Configuration new.
]

{ #category : 'accessing' }
BackendTouchBarRudesheim >> defer: aBlockBlockClosure [
	^ aBlockBlockClosure value.
]
