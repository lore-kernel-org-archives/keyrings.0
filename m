Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497709;
	b=UW5pliuAmEdnNhtPqoL+gfRiqgC4uf4yCyqRTPTJZ8My9zldCmCwkofj054vPvICDs5U
	 xLP5/B52YDQfRaFn4EO4Pmb3AUGKOVocx4TymScL3CsLgb3bF95rk4C+dZtDIKxd4ETYk
	 SKLCbMlnimYFSqBnn6nRGDIROa/AzM4yNgzM3Fsp/gJiAMWrurGPTKiaXbiVrexaOYLF2
	 AUESJuz9N1t7YYIqolITDBrzAonyLh73T0A7rcPvqbQwclmownbX7VCle8l6bl4BqWncF
	 Hpr1rNtlSKtUbUChKWt7XQGDTBXqQ08+lac/k1ZnrUP4fzcrx29vuq3BYjHgsFJM8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2OUrGelOxntCT0JoNEdWSb25Q7kuwTX0oxTqKeNakI=;
	b=5rI/Epmc8KoiNZuk9hcVunKwEojBdRAA/POwq6OZfWa3gm2pLFDIbkYS4dq0FJDSX58h
	 ttcxZR5delfWMcing/DmhgcNn8ZUndFQ3+uH2S0yyD6RYcipNl+VwNTkbjhQwpInsEKhn
	 v72MMSflzQrn/PDJ4fQPLJrL/kTx/SVAhQ/OeaNRADwiF54Nr/NQcAbUpra6C9NMALZTk
	 1WFmMM/NYG1SoMg7i7gt7HJlhm70P1FJggPpunwJyQrqiRDK+aPl+QM6v+mc/aN4PA+hh
	 N9v4zwyy3GOHQqZxeO+q8jwlFkRhjOz23ng3rRiYwxCs691z0iANarNYa1pBZoWHAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn6Y4I+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 36D64606A31F;
	Mon, 28 Dec 2026 22:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn6Y4I+G
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6CA011F000DC;
	Mon, 28 Dec 2026 22:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497709;
	bh=B2OUrGelOxntCT0JoNEdWSb25Q7kuwTX0oxTqKeNakI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mn6Y4I+GabsrOlm7B9RQA8l5vet0XjSkTqZX7F5W5+AysGYMfxaRb987w9HB/8EVN
	 7xR5d52GMy8kYkFR4oLk5AJ4ni8uQq2ephj+YS8WPgzPWgxz2Tx2+gJWbU6j9YDpCX
	 QU/3Bp2OsDQBXW24ajOQcbNl48UirkXufXx0jVQaLr3FMshxftHjzSLbk8dWhXkfPh
	 IASrJot9JKNFhWPfeQqHB/6zE0dlNez3FtAxBmc5BdMYojkVHjMARq2DO3RCRPYn9a
	 hKz/6qk3IyVg02h1m8aKOkmBGjjA2HWjuQnbpOtFnMJ6aFvgR0rO+yQEupNBZPgSaO
	 XltizPixmWM9Q==
Date: Tue, 29 Dec 2026 00:41:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
Cc: dhowells@redhat.com, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Hsiu-Chi Tsai <hctsai@linux.com>
Subject: Re: [PATCH] Documentation: security: keys: process and thread
 keyrings use quota
Message-ID: <azLlqS9nFnvuo8Ki@kernel.org>
References: <20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw>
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
In-Reply-To: <20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw>

On Tue, Dec 29, 2026 at 04:02:49AM +0800, Hsiu-Chi Tsai wrote:
> From: Hsiu-Chi Tsai <hctsai@linux.com>
> 
> core.rst says that process-specific and thread-specific keyrings are not
> counted towards a user's quota. That has not been true since commit
> 7e047ef5fe2d ("[PATCH] keys: sort out key quota system").
> 
> install_process_keyring_to_cred() and install_thread_keyring_to_cred()
> pass KEY_ALLOC_QUOTA_OVERRUN. With that flag key_alloc() skips the limit
> check but still adds the keyring to qnkeys and qnbytes. On a 7.0 kernel,
> the key count in /proc/key-users goes up by one when a task creates its
> process keyring, and by one more when it creates its thread keyring.
> 
> Fixes: 7e047ef5fe2d ("[PATCH] keys: sort out key quota system")
> Signed-off-by: Hsiu-Chi Tsai <hctsai@linux.com>

Commit message is filled with slop.

E.g., it references 3x to 7e047ef5fe2d in various different
ways (with v7.0 indirectly). This is what bots do.

Only the usual QEMU version and similar useless information
is missing this time.

You're better off writing your own commit message.




> ---
>  Documentation/security/keys/core.rst | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index a60b2f7..76a5a4f 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -179,8 +179,9 @@ The key service provides a number of features besides keys:
>       files.  The root user may also alter the quota limits through sysctl files
>       (see the section "New procfs files").
>  
> -     Process-specific and thread-specific keyrings are not counted towards a
> -     user's quota.
> +     Process-specific and thread-specific keyrings are counted towards a
> +     user's quota too, but creating one does not fail if that takes the user
> +     over quota.

Please find a better phrasing for this.


>  
>       If a system call that modifies a key or keyring in some way would put the
>       user over quota, the operation is refused and error EDQUOT is returned.
> 
> base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
> -- 
> 2.53.0
> 

Br, Jarkko
