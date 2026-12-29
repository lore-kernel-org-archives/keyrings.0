Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583332;
	b=MCsC3O1Dd7t/iJe+DXgZiDJiAYYvhOmr6sapddDGeTpqlg5gAq/Dhe0CfEkyzYLcH4TG
	 UFugJ55TNR/i6fqKsa4gQr+52igrEQkw2OT4xC+L/nXxdDzan8LDUtC3ZZROfpBcCOLZw
	 0nqeqjZTHIRYU81qKIR0HfYAUV6rIvGUW27fmr5E4BLkb2wU9X7B1EoUt5lFs0Rwy0/wD
	 X2xMlykI4sRE+GqxQoNzv1au9BrsfxTsqsg4FH1mVTCuVFSmlRkdJnoi2eUd6FONGVQ6p
	 w/EyBfvarXIU3RNqEbwpZwHNJE+fLEe8RHFYFTAWXjQJ4qbnx8JZVWBZwBNqkcuXMZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583332;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5pU30Hhm2NuR0E92S2vgagxmZd/Ed00+17M/HyXCEBQ=;
	b=3in3WswfcFkHeG26vQZk6WWBBOUtxH4jaGxMr2FktRn7m2mNnmu67nodRtFvlLwAvOgQ
	 xtzhVn+t8P/d/gEZ7dDMmD0Pq8/McMiKQCRn0AHPgHbpc1xJ4FrfcmBTv6PIK7TrxC9RM
	 2T0w3g+gdXh6zLZZ09XWstEA3N7TuUHdnQTuXc87Bkr1EgjpVwEPRnwnUBh1MApcEzwRr
	 MijyddCr1gaA8hgOMLbH/7H9lpovQprlDyQcickV1WxrSZ7GTY2ZRzlsYdv58wEu7lcuS
	 UUghYZgBuYIbcZKu6hqwC7pAAMdlk3m93rl1ukcTfpCxrZ5T9wbJWlaPNNyMleAluOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M52bIsgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D8A55606A31F;
	Tue, 29 Dec 2026 22:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M52bIsgZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E20151F000D9;
	Tue, 29 Dec 2026 22:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583332;
	bh=5pU30Hhm2NuR0E92S2vgagxmZd/Ed00+17M/HyXCEBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M52bIsgZqgjbNUOynRbta6nX+ulmh5FHd4l2WW5w7sDyN11de37fGVhZwsYEqTAZk
	 6AOF7dlko+DdPtW1QB98RwPkIUhgDtRxDUBn6Itm5af/iGe1FjXCtZtNI+OvPBAC6/
	 LcZDmut38Db2JmDJt3eU+I919U8Aj0HeSP7sqq7/hYGaV2U+VbyOySAEtwt9sw/rJe
	 6K8vVG83SYG0zpla42sK9nWIetfarnPWM4CtfR5fh7iNhKhzYB0QIygS6K4Nt1R86o
	 b54BitHbo2SH81iWMxD95NZqofapPckPwOCuWC95NXzov2ie5iQK4bJovIdbpwuMli
	 i8quJii9DGAug==
Date: Wed, 30 Dec 2026 00:28:48 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mingyu Liu <Edwardliu0214@outlook.com>
Cc: David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guicai Ma <maguicai@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] keys: Enforce keep guard when moving keys
Message-ID: <azQ0IBG-dXltC6ZC@kernel.org>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
 <ME0P300MB06185D5F57F76AAF9D386CDFAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ME0P300MB06185D5F57F76AAF9D386CDFAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>

On Mon, Dec 28, 2026 at 10:41:06PM -0500, Mingyu Liu wrote:
> KEYCTL_MOVE removes the source link as part of moving a key between
> keyrings. keyctl_keyring_unlink() rejects removal of a
> KEY_FLAG_KEEP-protected key from a KEY_FLAG_KEEP-protected keyring, but
> key_move() is missing this check, so KEYCTL_MOVE can be used to take a
> protected key out of a protected keyring.
> 
> Enforce the same restriction in key_move() with -EPERM when both the
> source keyring and key are protected. Leave same-keyring moves as a
> no-op so callers can continue to use KEYCTL_MOVE idempotently. Document
> the errno so callers can distinguish the protected removal case.
> 
> Check the flags after __key_move_lock() has taken from_keyring->sem.
> __key_instantiate_and_link() clears KEY_FLAG_USER_CONSTRUCT before it
> sets KEY_FLAG_KEEP on a new key, while holding the semaphore of the
> keyring that the key is being linked into. A check made without that
> semaphore can run between the two, miss KEY_FLAG_KEEP and let the move
> go ahead once the semaphore is released.
> 
> Fixes: ed0ac5c7ec37 ("keys: Add a keyctl to move a key between keyrings")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
> ---
>  Documentation/security/keys/core.rst |  1 +
>  security/keys/keyctl.c               |  2 ++
>  security/keys/keyring.c              | 15 +++++++++++----
>  3 files changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index a60b2f725..580803b1f 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -616,6 +616,7 @@ The keyctl syscall functions are:
>       A process must have link permission on the key for this function to be
>       successful and write permission on both keyrings.  Any errors that can
>       occur from KEYCTL_LINK also apply on the destination keyring here.
> +     If the key and source keyring are protected, EPERM will be returned.
>  
>  
>    *  Unlink a key or keyring from another keyring::
> diff --git a/security/keys/keyctl.c b/security/keys/keyctl.c
> index 22cdec278..e3b1ee5ea 100644
> --- a/security/keys/keyctl.c
> +++ b/security/keys/keyctl.c
> @@ -588,6 +588,8 @@ long keyctl_keyring_unlink(key_serial_t id, key_serial_t ringid)
>   * the caller Write permission.  There must also be a link in the from keyring
>   * to the key.  If both keyrings are the same, nothing is done.
>   *
> + * If the key and source keyring are protected, -EPERM will be returned.
> + *
>   * If successful, 0 will be returned.
>   */
>  long keyctl_keyring_move(key_serial_t id, key_serial_t from_ringid,
> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 5080047ae..26895a52c 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -1522,10 +1522,11 @@ EXPORT_SYMBOL(key_unlink);
>   * some of the user's key data quota to hold the link on @to_keyring.
>   *
>   * Returns 0 if successful, -ENOTDIR if either keyring isn't a keyring,
> - * -EKEYREVOKED if either keyring has been revoked, -EDQUOT if there is
> - * insufficient key data quota remaining to add another link or -ENOMEM if
> - * there's insufficient memory.  If KEYCTL_MOVE_EXCL is set, then -EEXIST will
> - * be returned if there's already a matching key in @to_keyring.
> + * -EKEYREVOKED if either keyring has been revoked, -EPERM if this would remove
> + * a protected key from a protected keyring, -EDQUOT if there is insufficient
> + * key data quota remaining to add another link or -ENOMEM if there's
> + * insufficient memory.  If KEYCTL_MOVE_EXCL is set, then -EEXIST will be
> + * returned if there's already a matching key in @to_keyring.
>   *
>   * It is assumed that the caller has checked that it is permitted for a link to
>   * be made (the keyring should have Write permission and the key Link
> @@ -1552,6 +1553,12 @@ int key_move(struct key *key,
>  	ret = __key_move_lock(from_keyring, to_keyring, &key->index_key);
>  	if (ret < 0)
>  		goto out;
> +
> +	ret = -EPERM;
> +	if (test_bit(KEY_FLAG_KEEP, &from_keyring->flags) &&
> +	    test_bit(KEY_FLAG_KEEP, &key->flags))
> +		goto error;
> +
>  	ret = __key_unlink_begin(from_keyring, key, &from_edit);
>  	if (ret < 0)
>  		goto error;
> -- 
> 2.43.0
> 

I'll have to look this later with time.

Br, Jarkko
