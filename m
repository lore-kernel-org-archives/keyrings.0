Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893005;
	b=wai/HOJBWIJFf3uOD1VQaqIlaYYxbcOPnBwPevwjTiFB49r5Ut+nvrkC/4sN9gEAWUfr
	 AhNv+D9UkjH/NM9joYE5bzmFTLIulqqfwWUYfwzKK2SSxHY0xsAyppvNe5hZpYIWQ2Siv
	 oJspjEQT60isfrzi3cbjZkXuBEYASl1tT2ta5RLzBtIuEZ4eQ6aWonFHTSe/XfsMHIwXW
	 n2GBWAzWKjNL2i9dhDofaBWjWVYgR7CtOqD6MwPK4/J9DHrLZbdJHi9PnSJeJDhkbAtYj
	 ZyPDnsBmZQBWpC6pyB1Prj3Jk5paGo2a+/JpC16aP8QxevctDZ8vlWE7lsGC1iR/ojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893005;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qoi0yPMSS6urMKsPIT52kPnfXK3xEC4ToVGQ1vGR2M0=;
	b=MljLkpcbN5bTi9SedsN+Obg40y0qUMMrUyQEmW160MU+Eq72bl+hB8m0r73lhxIOKi7I
	 my2PzFqv88IYmXyq0sYuxP7/txt920C8QGFffue3NqsqdNLCoOL3qloqg1GKD7soO+J+v
	 IvdFXKMDh0NSdnQSuid2j12xBXjudgrwLsemjNFVaMxF2/HOTTXz8wvoxDcGAbhjiyGx8
	 mWFwJMScvFzNE0t7qlgauV0ZNsW/HevaQrFDso0xfrwxO8+IgsAbTtyH1VUMwz7fmFEZU
	 gH8jdU49jYPX9xM/6V60nFPg6W9KL+aPTZ3PJuiGlPZ41pOLC5tNUKGrXKVDq/saK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAMIbiFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BABA0606A31F;
	Sat,  2 Jan 2027 12:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAMIbiFH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CCF4E1F000CA;
	Sat,  2 Jan 2027 12:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893005;
	bh=qoi0yPMSS6urMKsPIT52kPnfXK3xEC4ToVGQ1vGR2M0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OAMIbiFHatKeB55PDzo1pQDIEVb3e8S0OjtjSeymSMFdsHlR4HhIbZW82iiFwi/wX
	 VfK01aeMN/nT/kpXMzaWIGz7C1pGayPvF1zcOYUbP+VTrK0ajCMak3KsrITcHrXkSr
	 +NLR29RpRWPs3QWv6cr9dVedj0qT0v4d4kZ9v1icpESrQD4SNCeq4oXFLyZHo+8s9B
	 DjsJJhKnvfPliZsNZeN/mg5UsZjfaqWABqBYVkMRcAPSVWD1tipCNmAao8AlklG1vj
	 mAfewmjVjerPu5QbQBLas+qxaQWCUraeVbic8gpZh/3KiauRAJ0tiorLl32l66ZHEn
	 OxfWxrDI1Fu+Q==
Date: Sat, 2 Jan 2027 14:30:01 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Laurent Bigonville <bigon@bigon.be>
Cc: dhowells@redhat.com, keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>, stable@vger.kernel.org
Subject: Re: [PATCH] KEYS: DH: Fix KDF parameter layout for x32 callers
Message-ID: <azjtycQ6Wva0OkdU@kernel.org>
References: <20270102120229.165444-1-bigon@bigon.be>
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
In-Reply-To: <20270102120229.165444-1-bigon@bigon.be>

On Sat, Jan 02, 2027 at 01:02:29PM +0100, Laurent Bigonville wrote:
> keyctl(KEYCTL_DH_COMPUTE) with KDF parameters always fails for x32
> processes, typically with -EFAULT.
> 
> struct keyctl_kdf_params contains two pointers, so its layout differs
> between 32-bit and 64-bit userspace. ia32 tasks enter through
> compat_sys_keyctl(), which converts the structure, but keyctl is a
> "common" entry in syscall_64.tbl, so x32 tasks enter through the native
> sys_keyctl(). keyctl_dh_compute() then copies the 44-byte x32 structure
> as if it were the 56-byte native one, and the two 32-bit pointers are
> combined into one bogus hashname pointer.
> 
> Use the compat handler when in_compat_syscall() is true, which includes
> x32. Plain DH computation is unaffected, as struct keyctl_dh_params only
> contains 32-bit integers.
> 
> This was noticed through the keyutils test suite, whose
> keyctl/dh_compute/valid test fails in the Debian x32 builds.
> 
> Tested in QEMU with a small program using the SP800-56A SHA-256 vector
> from that test, built for amd64, x32 and i386. Before this change the
> x32 KDF call returns -EFAULT; afterwards all three return the expected
> output. Also compile-tested with CONFIG_COMPAT=n and with
> CONFIG_KEY_DH_OPERATIONS=n.

This paragraph is essentially LLM clutter. Drop it.


> 
> The analysis, the fix, the test program and this changelog were produced
> with Claude Code (Claude Opus 5.6).

Drop this paragraph.

> 
> Reported-by: Bastian Germann <bage@debian.org>
> Closes: https://bugs.debian.org/1159840
> Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurent Bigonville <bigon@bigon.be>
> ---
>  security/keys/dh.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/security/keys/dh.c b/security/keys/dh.c
> index da64c3584..7c877b9d8 100644
> --- a/security/keys/dh.c
> +++ b/security/keys/dh.c
> @@ -4,6 +4,7 @@
>   * Copyright (c) 2016, Intel Corporation
>   */
>  
> +#include <linux/compat.h>
>  #include <linux/slab.h>
>  #include <linux/uaccess.h>
>  #include <linux/scatterlist.h>
> @@ -303,6 +304,13 @@ long keyctl_dh_compute(struct keyctl_dh_params __user *params,
>  {
>  	struct keyctl_kdf_params kdfcopy;
>  
> +#ifdef CONFIG_COMPAT
> +	/* x32 uses the native keyctl() entry point, but has 32-bit pointers */
> +	if (in_compat_syscall())
> +		return compat_keyctl_dh_compute(params, buffer, buflen,
> +				(struct compat_keyctl_kdf_params __user *)kdf);
> +#endif
> +
>  	if (!kdf)
>  		return __keyctl_dh_compute(params, buffer, buflen, NULL);
>  
> 
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
> -- 
> 2.98.0
> 

Br, Jarkko
