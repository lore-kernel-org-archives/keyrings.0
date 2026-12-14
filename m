Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215845;
	b=SUypHbS4NhsJ6FCmNmXGxhEVdA2wnJ3LapswywbMn4FJtUNgzp5p+Ay7OwcljXhFFgLF
	 o2KU1gsOHbQNGycKcKTJZR+EGZ7PtPPTA3CJeJgD0x/GHCWzUfvc20rUdJ9U/C5LSjzfu
	 xg5al6LdfUdQDhSWL/EM45vPqwa6Tc1E8rCapKcqQLZmwlduECgpbwnOU0rAfmHvq3v+/
	 Itw8nHFi4Hk1kbz2nBy9fRxGrZ0TQbDMLjiA5knQsnt+0ANNFwDWmqMmU3gJlJM2QuoCM
	 /X3+IsMuTi7kLGAWFAB13xc+aQX+QZIbKjm4Ss9vvJ0mS24OfvrgJN46gBO3+P4NGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=maCvMa4WUBV3UUgnWlXNbYbZh144xnniEDggEdvQ4I0=;
	b=ZAffD3bG5vjCFF/s6zWurs0d0mkzDcN3o5lAOgnvVALrA24OXEdvAv2Cok8QIwP7cp88
	 voIZ51KFulJKLRJkRat/iqH3rboZss/xBc6yFsi3l8oqQu9qXkopSawR/d3q1xZlWtvHc
	 gozNmh+OXca3mqI2UnNVTuVAkUqjuatAFixL3NvR9HiVjgdu8Q6CD5ibsVmlOCE6DeFyc
	 nP0UhBMi29eLOyT89TVwhu6l6ln/zswRoj2gdBiTlgo09jy/JwD5Oi6KoOFJoh5OVdFNo
	 Yakf/YJ2UNxTRkHB5Mu+tyynMG9yVVN24fw/O4vQo5X2kmbLYQVeKxIPgXYj7WqfCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=merEnl38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9A4606A31D;
	Mon, 14 Dec 2026 02:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=merEnl38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EE11F00936;
	Mon, 14 Dec 2026 02:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215845;
	bh=maCvMa4WUBV3UUgnWlXNbYbZh144xnniEDggEdvQ4I0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=merEnl38h64PLiZ+PCdbdiNqjml07Uw+J8HE0uYU3Jdm6af814lzaVDQxHCcO1Nrv
	 SgmbTp9qQdvDbNHgdziVJr3LhvwYJM71AOkpUwwwpNGj523Em32Ydd+UhgFXXZI/iW
	 nyYWKwgTjZFL+mQLqanvYILXVlL5lhjU6wdFVX7iXHnVnFqjPxslPqd/T2ssrxoLat
	 e/Ar5HrGOEbOvn3x+GanfoL7+CwmB6RmHhsMcW/zvVfrhIAxvkXoKnasFVSUzJD+5N
	 iSba6D4vSMlWkQy8ZUxXcSUI3mqBG6htZ3WD13gyCkZSU4iqvq1VV+ONqK4MhDgwVX
	 H7n/qXM1k9JAw==
Message-ID: <sashiko-outbox-267678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/32] tpm2-sessions: Add SHA-256 policy sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "Alec Brown" <alec.r.brown@oracle.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Daniel P. Smith" <dpsmith@apertussolutions.com>, "David
 Howells" <dhowells@redhat.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Jonathan McDowell" <noodles@meta.com>, "Justin
 Stitt" <justinstitt@google.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Ross
 Philipson" <ross.philipson@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261214021420.1799762-22-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-22-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:37:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm2_start_policy_session() omits locking and context
  documentation
--

commit 5d1d504956d77da7b322cd030e914c8502c8807c
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm2-sessions: Add SHA-256 policy sessions

This commit refactors StartAuthSession handling into a shared helper and
exports tpm2_start_policy_session() for SHA-256 policy sessions, while
renaming tpm2_KDFa() to tpm2_kdfa().

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index ffd3668d3496c..ba245efa15659 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> +/**
> + * tpm2_start_policy_session() - Start a SHA-256 policy session
> + * @chip: TPM chip
> + * @auth_value: Track the session for PolicyAuthValue HMAC authorization
> + * @handle: Returned policy session handle
> + *
> + * A tracked session replaces the chip's cached authorization session. I=
t is
> + * salted when bus protection is enabled. The caller must end it with
> + * tpm2_end_auth_session(). An untracked session remains unsalted and mu=
st be
> + * flushed by the caller with tpm2_flush_context().
> + *
> + * Return: 0 on success or a negative errno.
> + */
> +int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value,
> +			      u32 *handle)
> +{
> +	if (auth_value)
> +		tpm2_end_auth_session(chip);
> +
> +	return tpm2_start_session(chip, TPM2_SE_POLICY, auth_value, handle);
> +}
> +EXPORT_SYMBOL_GPL(tpm2_start_policy_session);

[Severity: Low]
Should the kernel-doc for tpm2_start_policy_session() document its locking
and context requirements?

It sleeps on GFP_KERNEL allocations and TPM I/O and updates chip->auth
without internal locking, so callers need sleepable context with chip
operations held via tpm_try_get_ops() (as documented on tpm2_read_public()
in the same file).

Also, unlike tpm2_start_auth_session(), a tracked policy session
(auth_value =3D true) must be ended with tpm2_end_auth_session() before
calling tpm_put_ops(), otherwise another caller could observe it in
chip->auth and reuse it via tpm2_start_auth_session().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D21
