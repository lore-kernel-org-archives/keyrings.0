Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599084;
	b=C8QTaVi3j+1Ba9M398V1e8z1XEtCE8rh4D/y8y+qU7C4X4BY2+8vusMraAuzYT88SHYc
	 hOJUpnIdyUDrSG0YXzbXBZwVidxMI4C0ZR2BUGtsV+7T9adiDUdyNDGTFhsblDl89JztS
	 SvIRNiAV6WdYP4NO8eOyXZGjqkybjumlQ3AXw6U+JR2+LqVOVry1OKidLbeeyG4OBC4ov
	 MA5mHFotWyA3dHC/ViAe9fR6OQl0WcZbJv4yRZP8CnlTq9YTtTeHIEJiZl/pUL6vJIMze
	 CuqIX2aRS+3DzK3im7O/3SzPB11/3nFYOBJa1WUiGF8ViBk+WOuAM3CrLjqbaAFOcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3QeIEN7zN1cSCvY0aZBQHY4ciQgo3ubI1dTqh/Z3k58=;
	b=csPpJqp3au14lWW+9+FzZVgIwXYRXoAQeOsiuiaSjS5H95S2Tc+cQoI5oJop2S+l4hTd
	 uao6mByjvkXw6qIfO2OJ40N1fOTPkyrJbHe8Me8729iZ3AD+c0x90Yf4cvw6vNV2tocI7
	 U0FyIf0fBJIgVM2Cs6hWP4Mt9P4tsAmQug9LfBvN4wOZ7L1y//PCCXzxkJhgyixZQ1B1m
	 lRlmWHXquKxy/Bzmg8GsLmFI6AkzGjtcF3l1HmZvUtEevPin/Mg9h1RzHEzG+2Q7uLFcb
	 LtKbycaCVQUOw/BV4JryelWkIhNs2AflG/1nT+G/cHER2e+VJ3L+4XdiEd8586hlAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6jstNME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 54FA4606A33F;
	Fri, 18 Dec 2026 13:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6jstNME
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AF0B01F000D9;
	Fri, 18 Dec 2026 13:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599084;
	bh=3QeIEN7zN1cSCvY0aZBQHY4ciQgo3ubI1dTqh/Z3k58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L6jstNMEFCHYd/jnaI5k2IQWrUkN4dSx6gebv3Y+uJr5AXPTzaj/aKOAeeaDkf+RM
	 wTadH9S2m43aB2zTRo0Hm4rUtr5Sj7WoiUX8LtYX6044B7iR+ZCVhKrQo8jPXiNEK7
	 sPUzC+xz/UkM0ziSL5vLfU2kdAzzYW4hqq9Vn/U6Q3WkWr7bN4Jg6f8tlC5HjEBtsJ
	 4zmNyP3PnLf1lyD06bjdJAPR0upkoZDrc/oHKD/IPBpmalAWtHfOG7a8BT69odvcJM
	 aSJ03IXJdFt5ImxaoeQR8C8csCizQq/4+482FZbRZcALq8N/gMnnj2Rs8yzZDDV930
	 JIxe2YWxxGJhQ==
Date: Fri, 18 Dec 2026 15:04:40 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH v11 02/11] nvme-keyring: use user_describe()
Message-ID: <ayUvaJn6uMVJ55Yb@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-2-4f55c49de35a@kernel.org>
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-2-4f55c49de35a@kernel.org>

On Fri, Dec 18, 2026 at 01:58:31PM +0100, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Reviewed-by: Martin Belanger <martin.belanger@dell.com>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 
> -- 
> 2.51.0
> 
`
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
