Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733981;
	b=4xApirlNuAu7Yt4gIjXu3dT2odawhxNYblRqkFxVVznFnPG60Xchz1B33jcvHiCJRvIO
	 4Nc4ALU3eap3NgpzWeO+mdbnUaY1llIXuGb0p8No6ZM3jOEXfzfxtbk58Smh1581KpoRK
	 cCq+xINyzxauWywBidgDj9ydCuBvFsWrNDdVIOoDXd8Bv/HD0NJLPNmsrdKEIsHgRqPPi
	 A+BGoy1TMOt133bSqTECQh6U3s64ajS4MoXKTPMWqkFpRsBwRTecLWnk3KTePU7WPqrwI
	 wXhHXXOyYvp6A1Zyo5jlUIqSEWiX+kIIBk0i0/Alymaer2NIL2O5GQKfe2xyuq5+tAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M1zD5ENRb2QRgfqNrxqriLA3K7Nri347DVmqgbheQcQ=;
	b=z3gGOX0sMPcdsEd1mesHJniJ6zVmYAet4mb7qcCllBubZBtE5WNr9JcZ4snFSGp7uchz
	 uvXzVOqEft1riECwytBExXS1cNz317Rl/5Fb8csopHnTkSrybT0Top5K1edIWuy50wQou
	 YUIdavJfrbVRQO9o7bW94BavtOkWP4Gjq5j0/QJyKvWVTmQ+MvBdstE5qUryedZZC5j9F
	 DO1l4cFSJd98W2ZhXHs0T5CzEHmbjrA2J9HZDD9AcohZEXceg8s0E+vLlmD+7fQmE+Ysn
	 Na0J+zSjrq4cH9O0Z0sRJCV/0DjCgD9CNSy/K4NaURAokiVnuvqyhNfGbSSzfWmGmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVhT57pH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989D2606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVhT57pH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0FD1F0092B;
	Tue,  8 Dec 2026 12:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733981;
	bh=M1zD5ENRb2QRgfqNrxqriLA3K7Nri347DVmqgbheQcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVhT57pHHseVGbqsLo3NSAwVZeKYk9Fuk6/ig2HAI24O22SQgeGkkgjn3x+JT2DcB
	 07KkASnEbJeDubHASrU8tXVEJCKsUGB2MvIdnN0MVrkJsyoJIDZkD1UU1P/2IYjWVb
	 Og1O0HQM5hyXczBTAXlOstSZ1gOVPKDfu0gLM1GEg7A6/APuAaqDTXXXobvuZKMSz9
	 sxuuNJptTprJhlJaSeg8aURNB7dSNvcEwjDWG3l9DD4glvJRcA3nfsjpD4l7mQk2RU
	 fYEdhAfqyMuXAqfstLPOiCVWvdy7sRyAv94+Ys3bjk882pusk1khJMrAdfp5cjL7Ac
	 mj0BoDR1nWc5w==
Message-ID: <sashiko-outbox-256499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/15] nvme-auth: switch to use 'struct key'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-7-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-7-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:46:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-auth: commit message claims dhchap key type and read
  callback are new
- [Low] nvme-keyring: missing key->sem locking docs on
  nvme_dhchap_psk_hash()
--

commit a4a5b5f8ae67d433412f10b5cf2c7cfa64ffa81f
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit drops struct nvme_dhchap_key and converts the NVMe host and
target authentication code to store and manage dhchap keys via struct key.

> This patch introduces a new key type 'dhchap' to store the DH-HMAC-CHAP
> keys and modify handling functions to use 'struct key'.
> The now unused 'struct nvme_dhchap_key' definitions are dropped.
> The 'dhchap' keys are stored with a random UUID as description, and
> a ->read callback is implemented to generated the encoded data string
> as defined in the NVME base specification.

[Severity: Low]
Should this commit message be updated to match the changes in this patch?

The dhchap key type and its ->read callback nvme_dhchap_psk_read() were
already added in commit "nvme-keyring: add 'dhchap' key type".  This
patch adds the create, lookup, and hash helpers, drops struct
nvme_dhchap_key, and converts host and target auth to use struct key.

[ ... ]

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> index 8d00f2f754303..2f43517e38bc1 100644
> --- a/drivers/nvme/common/keytype_dhchap.c
> +++ b/drivers/nvme/common/keytype_dhchap.c
> @@ -220,6 +220,51 @@ static struct key_type nvme_dhchap_psk_key_type =3D {
>  	.read           =3D nvme_dhchap_psk_read,
>  };

[ ... ]

> +u8 nvme_dhchap_psk_hash(struct key *key)
> +{
> +	const struct user_key_payload *upayload;
> +	u8 hmac;
> +
> +	if (!key)
> +		return 0;
> +	upayload =3D user_key_payload_locked(key);
> +	hmac =3D upayload->data[upayload->datalen + 5];
> +	return hmac;
> +}
> +EXPORT_SYMBOL_GPL(nvme_dhchap_psk_hash);

[Severity: Low]
Should nvme_dhchap_psk_hash() document its locking and key-validation
requirements, or carry a _locked suffix?

Unlike nvme_dhchap_psk_lookup() and nvme_dhchap_psk_create(), this
exported helper has no kernel-doc comment.  It calls
user_key_payload_locked() (requiring key->sem) and dereferences
upayload->data assuming an instantiated dhchap key.

The unlocked debug calls in nvmet_setup_auth() are removed later in
commit "nvmet-auth: parse dhchap key from configfs attribute", leaving
nvme_auth_transform_key() as the only caller, which holds key->sem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D7
