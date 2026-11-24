namespace Jorati.Domain.Common;

public abstract class BaseEntity<TId> where TId : notnull
{
    public TId Id { get; protected set; } = default!;
    public DateTime CreatedAtUtc { get; set; } = DateTime.UtcNow;
    public DateTime? UpdatedAtUtc { get; set; }

    protected BaseEntity() { }

    protected BaseEntity(TId id)
    {
        Id = id;
    }
}
