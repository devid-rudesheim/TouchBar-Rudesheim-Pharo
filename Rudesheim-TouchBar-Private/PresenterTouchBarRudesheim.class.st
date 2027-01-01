"
Root presenter of a Touch Bar. Subclass it, build the presenters in #initializePresenters and lay them out in a left-to-right SpBoxLayout in #defaultLayout; #open then shows them on the Touch Bar of the running application. The presenter must belong to a SpApplication that uses the TouchBar backend.
"
Class {
	#name : 'PresenterTouchBarRudesheim',
	#superclass : 'SpPresenter',
	#instVars : [
		'installedWidget'
	],
	#category : 'Rudesheim-TouchBar-Private-Presenter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Presenter'
}

{ #category : 'namespace' }
PresenterTouchBarRudesheim class >> Popover [
	^ PopoverPresenterTouchBarRudesheim.
]

{ #category : 'closing' }
PresenterTouchBarRudesheim >> close [
	Rudesheim TouchBar Bridge uniqueInstance uninstallTouchBar.
]

{ #category : 'accessing' }
PresenterTouchBarRudesheim >> installedWidget [
	^ installedWidget.
]

{ #category : 'accessing' }
PresenterTouchBarRudesheim >> installedWidget: aWidgetContainerWidgetTouchBarRudesheim [
	installedWidget := aWidgetContainerWidgetTouchBarRudesheim assertNotNilRudesheim.
]

{ #category : 'showing' }
PresenterTouchBarRudesheim >> open [
	self
		installedWidget:
		(
			self
				buildWithLayout:	self defaultLayout
		).

	self installedWidget install.
]
