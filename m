Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215560;
	b=mrYZkpKIX1NXQ78C7eED9RqL8LN24e3o53vDAZT8taF4AUYK5p6mobowytOyVa/40aZr
	 XtUQ8wbgBU6aL+aKsew1dIKY/CubXCoh2FT8zADqHq5xlh5FG58b0ocPfK4YQewR3hcON
	 3WvhM5PWOZDid1WtRQiz4gg+2XeJdT3Go5Xuy2yku66oS8uRmYcGf9uuqIs9a+gtyVFUL
	 +/ROaOVqyZOmv2XglJLlpAVsYuBO322r23Kp6r9l+0fTN/9f443bdWxBNjO8mu33dmqWE
	 v8dI2AUmjLLewCIqvTw6d/AXN/OMiY0WWhhFRMuhcbX+jnTKo7Ftra/MWuukIQxtGjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EfZTQLvtSmuzfHWeNLq7ki94kvMs/fWDmW6wuRBcoV8=;
	b=YHQquC8b66n0fvSlMkUM57cxakBXJPubYMy1knjANW51kFaZshqfyvrLExna86xM+lge
	 0pWMAw5J79cPP126CRFynOwunl+xwepQe50ki1j1Ip+tovZmyyyCZ5d3nZrusLn6iVUUK
	 LBAN1tHaHvocAwsIxG890KAdvxIoEFzNJX88n2HeHn3dorLQ/TcsVROCZxJLocFAfkjbZ
	 /6gqmELUDUT3Oq2sBxiQRKtjXqzP6fW+d4IFHrSRIEFBn3Mf+yeQG4iFvUSNN1YmXY0U3
	 jJJljZ5fNlldOtj4V1hkYtukHSTPT+xxbHwkg8oHYHb5ZV9lCIdRLQ9BXxN7nCkF82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU20APj+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B70B606A31D;
	Mon, 14 Dec 2026 02:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU20APj+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BD31F00936;
	Mon, 14 Dec 2026 02:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215560;
	bh=EfZTQLvtSmuzfHWeNLq7ki94kvMs/fWDmW6wuRBcoV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mU20APj+jVD0MXpbDljKvFjsfF2YowcJCevRBEeYP/AAWHHndYnvQps/pI6aRe0gB
	 W2WMWFIkBnbfMinEHP2g0loenhdECohNYneltA62Ifb9KKG9x7Bpa1J+lYgKHcSykb
	 wEjAaJpnZuYy4JLBmZ96Sy9Wq9aafVEWAjStv9v0VezJS2OOddPkCXxLrEp92jNlBx
	 0bvi8+836jIxC3BV2l5vPCZNt4k2hYEt1JWSbaCkz4y5ZIhjZNTVW3AQhcdUYZTGIN
	 OWC7d7umDZC05Zp8qGzF3IP7DBDVmEk7V424t4yHTImjnWEToiVuTzCZt4ds+OPXKM
	 MEnWDA/MjG40Q==
Message-ID: <sashiko-outbox-267659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/32] tpm-buf: Make tpm_buf_read*() fallible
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
In-Reply-To: <20261214021420.1799762-13-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-13-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:32:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm2-sessions: tpm_buf_check_hmac_response() decrypts past
  parm_len
--

commit bf95715ee613ebabef64ba2c025675af2c9bf815
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm-buf: Make tpm_buf_read*() fallible

This commit changes tpm_buf_read_u8(), tpm_buf_read_u16(), and
tpm_buf_read_u32() to return a boolean status and write the value through
an output pointer, and adds response length checks in
tpm_buf_check_hmac_response() and tpm2_parse_create_primary().

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index f0d13a9ef4ff4..3df3e29bdbfbc 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -832,7 +876,11 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chi=
p, struct tpm_buf *buf,
>  			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
>  			  auth->scratch);
> =20
> -		len =3D tpm_buf_read_u16(buf, &offset_p);
> +		if (!tpm_buf_read_u16(buf, &offset_p, &len) ||
> +		    len > tpm_buf_length(buf) - offset_p) {
> +			rc =3D -EINVAL;
> +			goto out;
> +		}
>  		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
>  		aescfb_decrypt(&auth->aes_key, &buf->data[offset_p],
>  			       &buf->data[offset_p], len,

[Severity: Medium]
Can aescfb_decrypt() decrypt past parm_len into the response session area?

The response session area follows offset_p + parm_len inside buf, so
tpm_buf_length(buf) - offset_p always includes the trailing HMAC session.
If a response has parm_len < sizeof(len) or len > parm_len - sizeof(len),
both checks pass and aescfb_decrypt() decrypts session bytes in place.

Callers such as tpm2_get_random() only validate against
tpm_buf_length(buf), so they will copy those decrypted session bytes as
payload data.

Should this check parm_len < sizeof(len) before reading len, and then
compare len against parm_len - sizeof(len)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D12
