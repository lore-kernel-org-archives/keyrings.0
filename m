Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143176;
	b=gwFYxKG9UOSkbbaCUBZgOAb7xCPb8ozBnigcBkDZpxP8yc4X0LisgOaC0/lkJKXB+3DZ
	 MkuYT2xwWFzaX6LUnFb6VGHDsDHmBcP9x6TJppU+nL5GrMj3bVKfEINZ4s+XzkFw+EeS2
	 WrEXkgiNCAPpd+G9iVKQ4vjy/sMXQwHUnxeQf+kuKQwHD8834vsT4yVLRG4n/MwFtVdk3
	 vJ1sceION6vFgTmiagfFRZaipumOscwXgPBV72J5K0fbP01tlqr6ayPAp1qw3dA/Lzq5P
	 Z1FJsGAEXA+a7Y5yILrUmJ3od3Fg7Kdj+cUkmAcbEhgi0fkcs7QBK1d4LdqsynmMjCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U95OcJ3bMnv0h1F6QjK1JshnBxHlH/FfoIzX3KO3EM0=;
	b=d9LYIu+jD0hdfJXv52L0IHl0cJQmAhb5MrLqicsoBTwwqRwnZvXFUCpTPgcvSI2LPe9o
	 dird1zB+GMRpBVyK9PKEA2/ekPP344N+9mJCYMuhTM5onyPOiDfCiA8KfdLzW0W9Rar8B
	 t7X1kbQQSH4huN1vAEqDwn2/BqGjqEJdaFRFlF4gFqPew0vk/zPx3K07B9lu9L1M9FAw6
	 pM4VEMxlH3GbCBsNtcoxkqxuIK65gi/rCFpMa4+FWLJFLr8ke0FOp9d4jpYd/lrq/8xAE
	 wxjuyx06QQSFZW7r5VwOc+OaFzsiPa2sw4P23gY7AySxGcFuz791qdwuufDUXV/jdzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWmXmXTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 19C51606A329;
	Sun, 13 Dec 2026 06:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWmXmXTn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2B34C1F01562;
	Sun, 13 Dec 2026 06:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797143175;
	bh=U95OcJ3bMnv0h1F6QjK1JshnBxHlH/FfoIzX3KO3EM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bWmXmXTnuDUe7ZJyx7T6tR5JIqpUHvl8Fry6aO4ISgBIWexHdLNBJrfkuYGP/lYXR
	 WsuTFDsMu7/lC7ovz2RD+S0eVDMGMQh8YAvuTXOha38d544wNimB7ipZmM2Zs3yfCx
	 OPHvGClMz1EofvZdtfzyrxoGHNZDpGTZrN9BFwhmQu+C247nE7pXX+ks9dK3bHwT56
	 bLqRLt/w6KRSWBwPgeFf9qZ1QEWqgy2eA6bd4Q3s87R4SEmqL8AyB4OxJhI2Gr2qLe
	 7DydltsUoSIZ4k+CI0Zu0Jv1QbavTUQtOuxr8vpi6c/b+XQGT4eRJ2r1pgW9cmGmve
	 mtZ9z1zxGg46A==
Date: Sun, 13 Dec 2026 08:23:43 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: Re: [PATCH 1/2] KEYS: trusted: Remove dead branch from
 tpm2_unseal_cmd
Message-ID: <ax457_vlEWrJb991@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-2-jarkko@kernel.org>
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
In-Reply-To: <20261213002951.116290-2-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 02:29:50AM +0200, Jarkko Sakkinen wrote:
> TPM2_Unseal requires TPM2_ST_SESSIONS, and tpm2_unseal_cmd() always does
> set up either password or HMAC session.
> 
> Remove the branch in tpm2_unseal_cmd() conditionally setting
> TPM2_ST_NO_SESSIONS. It is faulty but luckily it is never exercised at
> run-time, and thus does not cause regressions.
> 
> Reviewed-by: Jonathan McDowell <noodles@meta.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Applied.

Br, Jarkko
