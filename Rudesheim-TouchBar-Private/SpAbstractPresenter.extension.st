Extension { #name : 'SpAbstractPresenter' }

{ #category : '*Rudesheim-TouchBar-Private' }
SpAbstractPresenter >> scrolledWidgetTouchBarRudesheimOwnedBy: aPresenterSpPresenter
selector: aSelectorSymbol [
	self
		owner:	aPresenterSpPresenter.

	^ self
		buildWithSelector:	aSelectorSymbol.
]
