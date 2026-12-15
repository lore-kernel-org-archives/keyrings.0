Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325902;
	b=XoI8YU4Ryr+AlHtSdIrmJJXAVg8kUS7VxCJ5pcrAc2ZirJHQDGNr5WCCQ/k8Smb+Kufm
	 RRjlLtULc/ibaVwgnaan3/Z8JRorm+AuLp7Zafk7IEidjuLdHR4xrNnDaH/pBNcpeHBdv
	 PlJZ2kn5YivjNa3DYlYZUW5e/RSz3NFLIUjHpLBYvVoaLgJGtl+6NnONsQ5tgV2miDbh6
	 c9alpqo3QLUBC5xnpLHT8LSZSSNDdLri3lw8hYrxYf6295OlHSZzAJKKAu23Ie+iUFO9E
	 IHtohHs6nCvfvktRjBn9l6yEFRuMtOeSbqfr0++gf4IAFxccDWPk9EvCUY3eeB44HUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ehmAmOivkXdEiFkb51GGGoDCdiOnNvqWuIehaorqX1Y=;
	b=dDwoXx3lNsakYhWDnXi7eUuLBsMRT4bE98siD5Cox1elhHBCkbyi5t2ZUHrXXAoGSHVJ
	 CIA8qkQQ+jSl/MhE23PhONuV4GegPtKj+ycxFVbvKdSaLBjTgph0ezI4MBH1/kMsms7To
	 HveRJCketxj6TgmbWdrKrOjG0st9IxHASqu548hxvoduqx7/udcZbTlCLEG6tr8UOI4ul
	 HnsvxYvec0TYqzYcIPqPxOqt/fUsYKBMr0EB2ykMyIjyaCMfDGVf5ZayzQCCdZNDWGpSd
	 9rDPVQoUcm4PO5XRT3FEDtU+LeL+sLurXaCuPMVnGxiDPp7JxyqWM43iOJBdJBGhwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UZk/91Cn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A0C606A31F;
	Tue, 15 Dec 2026 09:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZk/91Cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3601F00936;
	Tue, 15 Dec 2026 09:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325901;
	bh=ehmAmOivkXdEiFkb51GGGoDCdiOnNvqWuIehaorqX1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZk/91Cnd3WB8HP2xclQUfYiQpR+j1qfob2RfwmPIFOolPLt2ZCh+zVx2sipORN2k
	 cKN6wpoRL2v68ld8vTAkenw+ypxAKuXhAMV/P38jComkb1ItFbdb7qzvlZ0QOyYcMR
	 F0UtdTD9WcBV1FIrHqi5L+4ZH+RFE15p4WfhBTGJ1Tw04LiSr/xgmi/I/Mn1J59VZB
	 aXU3tcreBWFGdAZfumvmWt3yrNhSbdeZUEwblzTMgByTSqdmigSBWTBiifsS3AuJu7
	 ZLhpykBR/pIbFIkLRnzaKEkrTPKbcIOwQOZhs9Zr6qzmV+cciuJpsgYOeM/RZTvDF1
	 pTDLFkqP34fiA==
Message-ID: <sashiko-outbox-270277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 8/9] keys/trusted_keys: enable PKWM wrapping key
 selection by label
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261215084516.445037-9-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-9-ssrish@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 09:11:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] keys/trusted_keys: unratelimited pr_err() flood via
  wrapping_key=3D option
--

commit 09154267706f241da1a2b5085718204bd74597ad
Author: Srish Srinivasan <ssrish@linux.ibm.com>

keys/trusted_keys: enable PKWM wrapping key selection by label

This patch extends the PKWM trusted key source and PLPKS wrapping helpers
to accept a user-specified wrapping key label via a new wrapping_key=3D opt=
ion,
falling back to the default wrapping key when no label is provided.

> diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/tr=
usted-keys/trusted_pkwm.c
> index b5c3d17be475c..c44b50d68d4c2 100644
> --- a/security/keys/trusted-keys/trusted_pkwm.c
> +++ b/security/keys/trusted-keys/trusted_pkwm.c

[ ... ]

> @@ -108,8 +117,18 @@ static int trusted_pkwm_seal(struct trusted_key_payl=
oad *p, char *datablob)
> =20
>  	pkwm =3D options->private;
> =20
> +	if (pkwm->wrapping_key_label[0]) {
> +		var.name =3D (u8 *)pkwm->wrapping_key_label;
> +		var.namelen =3D strlen(pkwm->wrapping_key_label);
> +	} else {
> +		var.name =3D (u8 *)PLPKS_DEFAULT_WRAPKEY_LABEL;
> +		var.namelen =3D strlen(PLPKS_DEFAULT_WRAPKEY_LABEL);
> +	}
> +	var.os =3D PLPKS_VAR_LINUX;
> +	var.component =3D PLPKS_WRAPKEY_COMPONENT;
> +
>  	rc =3D plpks_wrap_object(&input_buf, input_len, pkwm->wrap_flags,
> -			       &output_buf, &output_len);
> +			       &output_buf, &output_len, &var);
>  	if (!rc) {
>  		memcpy(p->blob, output_buf, output_len);
>  		p->blob_len =3D output_len;

[Severity: Medium]
Can an unprivileged user flood the kernel log via the new wrapping_key=3D
option?

Any unprivileged local user can call add_key(2) (trusted_instantiate() ->
trusted_pkwm_seal()) with a nonexistent wrapping_key=3D label.  On each
failure, both plpks_wrap_object() and trusted_pkwm_seal() emit an
unratelimited pr_err() (the one in plpks_wrap_object() is also missing a
trailing newline), followed by a pr_info() in trusted_instantiate().

Calling this in a loop allows flooding dmesg and evicting other kernel
diagnostics.  Using pr_err_ratelimited() or downgrading expected
user-input errors (-ENOENT and -EPERM) to pr_debug() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084516.4450=
37-1-ssrish@linux.ibm.com?part=3D8
