Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122624;
	b=uRnkqZuLLA/PfXzkn9JwgLrQwtv4P7aY8nxB95Z+9jCMkIZSCT3tJSpzIrSN7U3C520U
	 CGkJHolqYrx/DvuKFs2urCLl3Ys6pNl8fo9AhGJ9YhJzADkyTaOTxf4bpl5Ac9g76x+jk
	 GZguJyNtCf+uZ2KQj8JKQnwUrJkj/5oCugnB0Vis9OV9hAIHkl3nb5aYPMzo11CfqnTzq
	 O7ztFaHIiDXiXIBx9qcv4TC/I5ImFK4QkHH86JNUbcKwG7s30nL5wIZqoimX9GAfeou88
	 suaTT6RIO2hZE7Quox2axt0czrwKdu9cgkHQardVmGzQpOwRr78GQT2j8fzpV8rd7og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iDcgzgT3a/2Qj0Cv63bY8W9svUiHmeanuwj6jCkemBE=;
	b=XXdrQ8wJNrwTxKnIss3hBm6DuNVlCUvRBx+6ptZqnAk0g6BMy6uoMrGEqNbULuT4iK48
	 Zlnp4rJ8SpNExBK/uBmvvl6y257a9AyhPbpX15yeq5tTf63htxhsm1sfpISrHbgV5FuST
	 iTdeHKdlrJy6rVFjVOb8cGnDDi0CPRnQGL/+Lq8sRyy7m5Hs1P+ZwbpOjkLevsIIguSOK
	 zByGCjSWbGs9VFquZldL8huHXPF/Bqgg8zhDIG7XB1QtMDuS40tDhVN35QrgFGGJ86F4F
	 aSFiQ0QBCVmoMnt3TboL3RnkG5pNn2fFiex4pH/4hS8GOMJBGmktxVnbl2jgs2r9Amw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgqXvqzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15243606A31A;
	Sun, 13 Dec 2026 00:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgqXvqzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A5F1F00936;
	Sun, 13 Dec 2026 00:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122623;
	bh=iDcgzgT3a/2Qj0Cv63bY8W9svUiHmeanuwj6jCkemBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgqXvqzP0w0TuXuEEb6ep7rbe5LQ9i8dWutDuuugUajI88c4yvCOrB6ED6AdwdefG
	 I6vExa2m8egYbnlFBIxdEiVIj+2wa9vmtU5eTuNQCzWjocN5DZ8vHv4IsE8XJpbJKv
	 C7kphJwmt8H6kAsVcO8uGQb5l/l5wzP+hj/wh5ZIXq80oCDEQm9AQuqztzNKyfNlsm
	 7Ntr6pQ65FrfkaZ+LwW8YoWpj+sshoe75FxQgoTRJQFj02QIL4hEazCSggXbJ47xsH
	 QLJ2wKwUTVKdDQPS7SoCW8vJLLh2ABdG+BM+POhtpH9332Lxu0lKuUmyC1wJz+fvMW
	 8MV6gZrxPBtSQ==
Message-ID: <sashiko-outbox-266143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] tpm: Replace CONFIG_TCG_TPM2_HMAC with
 tpm.integrity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org, "David
 Howells" <dhowells@redhat.com>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261213002951.116290-3-jarkko@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-3-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 00:43:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm: removing CONFIG_TCG_TPM2_HMAC silently disables
  integrity on upgrade
--

commit d97f8426a117b8ec8858134a649bf0b417caeeeb
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity

This commit removes the CONFIG_TCG_TPM2_HMAC Kconfig option and replaces it
with a tpm.integrity module parameter that defaults to 0, unconditionally
compiling in the TPM 2.0 HMAC session code.

> diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
> index 35aff3003a329..b8dacd9ac8091 100644
> --- a/drivers/char/tpm/Kconfig
> +++ b/drivers/char/tpm/Kconfig

[ ... ]

> @@ -27,21 +31,6 @@ menuconfig TCG_TPM
> =20
>  if TCG_TPM
> =20
> -config TCG_TPM2_HMAC
> -	bool "Use HMAC and encrypted transactions on the TPM bus"
> -	default n
> -	select CRYPTO_ECDH
> -	select CRYPTO_LIB_AESCFB
> -	select CRYPTO_LIB_SHA256
> -	select CRYPTO_LIB_UTILS
> -	help
> -	  Setting this causes us to deploy a scheme which uses request
> -	  and response HMACs in addition to encryption for
> -	  communicating with the TPM to prevent or detect bus snooping
> -	  and interposer attacks (see tpm-security.rst).  Saying Y
> -	  here adds some encryption overhead to all kernel to TPM
> -	  transactions.
> -
>  config HW_RANDOM_TPM
>  	bool "TPM HW Random Number Generator support"
>  	depends on TCG_TPM && HW_RANDOM && !(TCG_TPM=3Dy && HW_RANDOM=3Dm)

[Severity: Medium]
Does removing CONFIG_TCG_TPM2_HMAC silently disable TPM bus integrity on
upgrade for configurations that explicitly enabled it?

Because CONFIG_TCG_TPM2_HMAC defaulted to n, existing CONFIG_TCG_TPM2_HMAC=
=3Dy
configs represent an explicit opt-in.  Upgrading via make oldconfig or
olddefconfig silently drops the symbol, leaving tpm_integrity false in
drivers/char/tpm/tpm2-cmd.c unless tpm.integrity=3D1 is added at boot.

That silently drops HMAC authentication and parameter encryption, and
tpm2_attr_is_visible() then hides /sys/class/tpm/tpmX/null_name, breaking
userspace attestation.  Systems with locked or signed kernel command lines
also lose the ability to enable bus integrity at build time.

Keeping CONFIG_TCG_TPM2_HMAC (defaulting to n) as the build-time default for
tpm_integrity via IS_ENABLED(CONFIG_TCG_TPM2_HMAC) would preserve backwards
compatibility while still letting users override it with tpm.integrity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213002951.1162=
90-1-jarkko@kernel.org?part=3D2
