Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593846;
	b=x/ayBseBWJzRu5fP3NkKxcRrg9VwgItpfDPaxnQIc/8O7tRPTr6Y96RhTSHdsV2E0AX0
	 TyRKZ3f77eePIKIuHlIwyLI5CqjeNTN25+Gw0sth4F6DBZRH1HKTannFngOpIaznwuSGc
	 REv1Z4GoGI6avHDLLtEsXbVnoHdp1CVoV+K78lz9+J1lQz4T54akgQXcuKYGR8CMzHuu6
	 2brMto8XoUeiyyRRRFiK6RfF3ZJ5tEXnxRjs5Nizm8FHn/lBEtgZBX7VFjz00eZLBp1q/
	 khmqYw1eBZzVUHGg+LM73bkgCzPwMxfb77xV7rNG/FFYAATtInWX8GbtX2f72F7IsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oRqWD9FJzetnLRcDubRpyn9mohXfMpPkhzMDcA/VrS0=;
	b=Hor2TlPBHgGuIMFF9YKopqKjAwm80l6PZja5T+vxio6BJNVOyjVDh4cO7eq/I0wleaGZ
	 wA0KTjoRnGgjBU/oDip6fVWDickzGCSphgEkZ8EZlnEoJyyh3GQ+0A1qpbXrGD99FaIso
	 ZQM8l6womQJFLezrFNoCzzoxu7pAzVvBGdPPNWJO36XA7TI1Rk2QWlYl0wyKA7HdfR6t2
	 ixZo04U2lyib4jVBbRiylxC3JkLyTnGzadcxeDDv+uYgrb4QUiynEXh9VgDPeZ8Xxx0yk
	 9FVDnVmUw11EjB1LWQIVNjBK9Q3wb1A31tAxMpTh6vMNpuAzyVqwrXC56EYwZ0gvvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T05y1Kyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2502F606A682;
	Wed, 30 Dec 2026 01:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T05y1Kyt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 150271F000DA;
	Wed, 30 Dec 2026 01:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593845;
	bh=oRqWD9FJzetnLRcDubRpyn9mohXfMpPkhzMDcA/VrS0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T05y1KytysuZs+18baPXfwW4dJtAo4ndlj0W1CGSqkB+kpcJOTR/Njpuc1amSJ20Q
	 SfoxYJtviZy/ThE3NuYQzfVSnp4LmO9pbumQUflv1H1azLK1z7bpBUhY+9FSJH25Wh
	 +4AU0WdlOXKLuxY8cFIMpxNENRgD1C7/HPXFKoIacMYES6PQjAeWlBEh0ruAV93Q7P
	 GGITzCtDvGsyv92+A7JizAWm/eTDx3cm5wJfmyWR3uI/F7gkRTp3nTcPkvzwCBLIHl
	 slUbyySqM7Tr8FmgxZs1r1z6bW/sbt+Ew/nLRzVQdLZ2N2dtIupjCs4SqBgUM4dYVW
	 h+4bDmRH/rcaA==
Date: Wed, 30 Dec 2026 03:24:02 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: dhowells@redhat.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] KEYS: bound the number of keyrings visited by a nested
 search
Message-ID: <azRdMqiEz65dAk_6@kernel.org>
References: <20261229164916.46379-1-ihopenre@gmail.com>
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
In-Reply-To: <20261229164916.46379-1-ihopenre@gmail.com>

On Tue, Dec 29, 2026 at 11:49:16PM +0700, Lee Seong Hyeon wrote:
> search_keyring_tree() limits the depth of a nested search, but not the
> number of keyrings it visits. A keyring that is linked from several parents
> is searched again through each path, so the amount of work can grow
> exponentially with the depth. The whole search runs under rcu_read_lock()
> and does not check for signals.
> 
> An unprivileged user can stay within the default key quota and still make a
> single system call search for tens of seconds. In a VM with 2 vCPUs this
> took about 25 s and triggered an RCU stall on 7.4.0+ (ec4bfec84). On
> 6.12.123 it took about 73 s and also triggered a soft lockup. The task did
> not react to SIGKILL and another task bound to the same CPU did not run
> until the search ended.
> 
> Count the visited keyrings and fail the search with -ELOOP after 2^18. A
> search that reaches every keyring through one path only needs that many
> distinct keyrings to hit the limit, which is far above the default quota
> for non-root users.
> 
> With the limit the same call returns -ELOOP in less than 10 ms. Finding a
> key in deeply nested and in 150 sibling keyrings, searching for a missing
> key and refusing a cycle give the same results as before.
> 
> The problem was found with the help of Claude (claude-opus-5-6), an AI
> assistant, which also wrote the fix, the tests and this description. A
> reproducer is available to the maintainers on request.
Please write a real commit messagee and stop mentioning Claude.

I don't care about your text editor.

> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
> ---
>  security/keys/internal.h |  1 +
>  security/keys/keyring.c  | 12 ++++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/security/keys/internal.h b/security/keys/internal.h
> index 4cf6b8070..6009eb9df 100644
> --- a/security/keys/internal.h
> +++ b/security/keys/internal.h
> @@ -134,6 +134,7 @@ struct keyring_search_context {
>  
>  	/* Internal stuff */
>  	int			skipped_ret;
> +	unsigned int		nr_visited;
>  	bool			possessed;
>  	key_ref_t		result;
>  	time64_t		now;
> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 5080047ae..092280854 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -31,6 +31,12 @@
>   */
>  #define KEYRING_SEARCH_MAX_DEPTH 6
>  
> +/*
> + * A keyring can be reached through many paths, so the depth limit alone does
> + * not bound the search.  Bound the number of keyrings visited as well.
> + */
> +#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
> +
>  /*
>   * Keyrings are inserted at the head of @list, other keys at the tail, so
>   * recursive search can stop at the first non-keyring.
> @@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
>  			      (1 << KEY_FLAG_REVOKED)))
>  		return 0;
>  
> +	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
> +		ctx->result = ERR_PTR(-ELOOP);
> +		return -ELOOP;
> +	}
> +
>  	if (search_keyring(keyring, ctx))
>  		goto found;
>  
> @@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyring,
>  	}
>  
>  	ctx->skipped_ret = 0;
> +	ctx->nr_visited = 0;
>  
>  	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
>  		kleave(" = false");
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.53.0
> 
