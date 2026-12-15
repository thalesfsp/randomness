package randomness

import (
	"testing"

	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
	"github.com/thalesfsp/customerror/v2"
)

func TestRandomness_CustomErrorV2(t *testing.T) {
	// Positive: valid bounds generate a value within [min, max].
	r, err := New(10, 20, 0, false)
	require.NoError(t, err)

	val, err := r.Generate()
	require.NoError(t, err)
	assert.GreaterOrEqual(t, val, int64(10))
	assert.LessOrEqual(t, val, int64(20))

	// Negative: invalid bounds surface customerror/v2 sentinel errors.
	_, errMin := New(0, 10, 0, false)
	require.ErrorIs(t, errMin, ErrInvalidMin)
	assert.True(t, customerror.IsCustomError(errMin))

	_, errMax := New(1, -1, 0, false)
	require.ErrorIs(t, errMax, ErrInvalidMax)

	_, errOrder := New(20, 10, 0, false)
	require.ErrorIs(t, errOrder, ErrInvalidMinBiggerThanMax)
}
