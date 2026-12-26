Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292458;
	b=MoecUoSUb0ncRAPYXKypZPIM3HF8g6pxrwQPWrDhaQCNmAvPmwfQ9LQdvpnGIAad+QA0
	 ObHTHGqzDT5efWFELjzHmEeHjXjZSAGg8Yo5salZxkpdQi7nhP0gTiqIVFfJPKxNqQQO5
	 86WjzjrqxbSFuQ2SSW5STneJ/ztxbbjdrcLyoVl0cSajVMErZMTwCYqaYNrC6GabTypQf
	 5bFMQZVJ8h/1UWZyHeHZH1OOm2HrTtVRDxxZOfZ1Wi13VfPKIASQ8krRCyxcRTw59bNQw
	 dqS7bpMMe4ssPWBqA19NbKvgp6oWuWpbYyM0JvThRJevpXK32+4NAFOXeVWAO6Z/wCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M5loA65zqcbcgj9jC/dgHtfaDGy2ttyKeqceSMcEZGA=;
	b=A18bsmGbek2LB+/1fY5CYDojsalPIxwWlLa0Fugam8OSJ7miZzDb/ISF8IIGS24TI7+y
	 J6MtBXTsLEreSPTVTmefi0LpsZslowEJiqKf1gNKbmhrMs2LVwWtnWDClGsCal9drBlzf
	 lRiTalGR1boFyZdjGr7VvzXkWlXqQr7ZxiRmL4xNBX4dcveNNgC70L1ZQHvMG1XIMGLkR
	 s5eOlXGGjskzIwneUaqtI+2YcesAiG2VXDTYR/E6++s3Xyc6QI/5W71IMnVE6qy/Ftdq/
	 sI5nfNc1VcfZ0JMh2WHTerhfr8GkQ51qM5F30fk+7kENVmxGPIPjBOUz9PicLhWiJYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CleabWdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6CE606A31A
	for <keyrings@vger.kernel.org>; Sat, 26 Dec 2026 13:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CleabWdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3791F000D9;
	Sat, 26 Dec 2026 13:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292458;
	bh=M5loA65zqcbcgj9jC/dgHtfaDGy2ttyKeqceSMcEZGA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CleabWdPKb5V0zFyc/eIPjZ12P+QI2ACjke2xJ7FxNR4tW6eTTwbnXcZmfpLSFJew
	 5EsYtzlCJ6nvS3Yx4qLYPFLmJZv3n4gw8sXDPWNkrX1EU1rV1zYDEilcyifothwRKV
	 OFHvbIMr1IzVuN43kAozognTXt1I/wLcYQLcdy+dh6lAa7v+zk5fsOrBVTxrJSO/Yv
	 2XBQ7Sryf6oAR1rrWLB3NumDN0sOorRlRCBJTEheml/HhBeTo6L+89lL0ThgFr+ygo
	 MD6kO6YVe9M/sCMZPRgOCFBowlPiLXhtcyvxYJB5FLsr/YbCQ4fyau85esS+2nDOnw
	 Jlsz/D9zBmIjA==
Message-ID: <sashiko-outbox-288977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Snowberg" <eric.snowberg@oracle.com>, keyrings@vger.kernel.org
In-Reply-To: <20261226132834.3387637-2-rc4d5a@protonmail.com>
References: <20261226132834.3387637-1-rc4d5a@protonmail.com>
 <20261226132834.3387637-2-rc4d5a@protonmail.com>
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
Date: Sat, 26 Dec 2026 13:40:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ima: ima_collect_modsig() conflates pkcs7_digest() -EINVAL
  with no-digest
- [Low] ima: comments in ima_modsig.c and ima_api.c contradict
  fail-closed contract
--

commit 0d9ec38668c3e1a09f34c2226f416999de0d6bae
Author: Ryan Prinz <rc4d5a@protonmail.com>

ima: Fix blacklist fail-open for ML-DSA modsigns

When pkcs7_get_digest() returns -EINVAL in ima_collect_modsig(), this
commit hashes the detached payload with ima_hash_algo so blacklist
checks have a digest to compare.  For any other error from
pkcs7_get_digest() or if payload hashing fails, ima_collect_modsig()
returns false so the caller discards the modsig.

> diff --git a/security/integrity/ima/ima_modsig.c b/security/integrity/ima=
/ima_modsig.c
> index e640a9a53508e..24b55c6426fcc 100644
> --- a/security/integrity/ima/ima_modsig.c
> +++ b/security/integrity/ima/ima_modsig.c

[ ... ]

> @@ -98,8 +99,12 @@ int ima_read_modsig(enum ima_hooks func, const void *b=
uf, loff_t buf_len,
>   * calculates a separate one for signature verification.
>   *
>   * Digest export is best-effort; not all signatures expose a single dige=
st.
> + * When no digest can be exported (-EINVAL), the detached payload is has=
hed
> + * with ima_hash_algo instead.  Every other error discards the modsig: t=
he
> + * caller treats the file as unsigned.
>   *
> - * Return: true if the file data was supplied, false otherwise.
> + * Return: true if the file data was supplied and a digest is available,
> + * false otherwise.
>   */

[Severity: Low]
"Digest export is best-effort" here now contradicts the next two
sentences, since non-EINVAL errors and payload-hashing failures discard
the modsig instead of proceeding without a digest.

The header comment above ima_collect_measurement() in
security/integrity/ima/ima_api.c similarly still says modsig is
discarded only when detached data cannot be supplied.

[ ... ]

> @@ -118,6 +123,26 @@ bool ima_collect_modsig(struct modsig *modsig, const=
 void *buf, loff_t size)
>  	/* Ask the PKCS7 code to calculate the file hash. */
>  	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
>  			      &modsig->digest_size, &modsig->hash_algo);
> +	if (!rc)
> +		return true;
> +	if (rc !=3D -EINVAL)
> +		return false;

[Severity: Medium]
Can pkcs7_get_digest() return -EINVAL for reasons other than a missing
digest?

pkcs7_get_digest() propagates any error from pkcs7_digest() before
checking !sinfo->sig->m_free.  Hardware shash drivers such as
nx_sha256_finup() can return -EINVAL from crypto_shash_digest(), which
this check treats as the ML-DSA no-digest case instead of failing closed.

Because pkcs7_digest() leaves sig->m non-NULL on error after allocating
it, retaining the modsig causes ima_modsig_verify() -> ... ->
pkcs7_digest() to hit the cached-digest fast path (if (sig->m) return 0;)
and pass uninitialized heap memory to public_key_verify_signature().

Returning a distinct error code (such as -ENODATA) for
!sinfo->sig->m_free in pkcs7_get_digest() and clearing sig->m on error
in pkcs7_digest() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132834.3387=
637-1-rc4d5a@protonmail.com?part=3D2
