Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733960;
	b=0Qfn3HP9+nGg1AEhbcil+HXUqti9+dRAYDharKKSoayD3WHicSPmNKbkLjkXw8r6kUlQ
	 RqGCGnItfNOYeq16S2/LzfguKIabBkg6rk8GVVkt619kN0u/VAelmT6KwUJSOnxdF+ZBj
	 l61naCaLq8FEt9Yux1CrLmcwKmc56p9E7O755p5xVnJenPFur7qEwz/1OBUKHg9xQKGGD
	 NeX1XHnha7dAjfy5647qtqf6/Sv3U3tmmKN2hGbVKzJfPmfNiq+tNZOgFL5j30D1cYH7C
	 qygQWBaPlV0Xfj989Gt+uFjqDKlOZpURl6jpOuSr8FtJBImJqDGCjwO1TeAzYJeyr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9PhDMDZmlYdCFOVIYnR08ScYfyykA7HIwtlJqZTlPA=;
	b=CrUXU5o3bmotLQZqyy0MGo/o9p+j7HV9zTgKCcLsacrUHTqWBoMuKen01+OP/F9/wzOH
	 oGP20e6pT0oemIi9QcTlLJcaI7q+M3BN5mXGTDIQUOE84W1MGzONZ3m7KsgEt8I4AN/ne
	 xuxri0FJif2ZJSWHmQJcicWdG/f9bAdgBwwEueB5cIZuSjk3etwp8/5O/XT80lnE9XWiA
	 NDRRNBd5dbM21UZkdlckYZvyGt38xjjHMEW+UuDQg4S8BXHAoT2rBss9sosdGLN7RTm69
	 Et5456NXTsGF0AiceStC3n9HNPi9uJUO8xg3JG7Vy6OxYwQOWqCKz8X5D56T0hL4nFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZwuVH9W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503B9606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZwuVH9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F371F00936;
	Tue,  8 Dec 2026 12:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733960;
	bh=j9PhDMDZmlYdCFOVIYnR08ScYfyykA7HIwtlJqZTlPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZwuVH9WQO1P2lASyfcrvJ99dhQkHR0fsuL/z+X7Y2QGjljzNqEGt3jkvhiszY5at
	 f5UXoOVbSuJvO1BgJ9UXWDKQVvn/jCklzhhv3F8DWQgKezhfCFGi+w91+xzkp9d++F
	 ykOnQNs0pze6KG/+84xgXMSg/E/HYpsGCxtc4Dla6MhZ0V6rtkGDCcr1Eju69rxQTR
	 3Ut1Bj/FVSI5jpkRbn/lHIv85l1wfIlwCAIuNjdthkRmdProNYygmCGd2+9CVVUkV0
	 N2JtmED/XPpgeI19gBfcqAZK7ldJ67eB2LQ8LDH5NLQIjGh6Vz4PMtP3lZgemU0rr0
	 pNXVMpqTfjerQ==
Message-ID: <sashiko-outbox-256498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/15] nvme-keyring: drop nvme_tls_psk_revoked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:45:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
  revoked/expired keys
--

commit ddbd293718c4f3f17c0923edea5838c583a741d3
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: drop nvme_tls_psk_revoked()

This commit replaces nvme_tls_psk_revoked() and nvme_tls_key_lookup() with
nvme_tls_psk_validate_key() using key_validate(), and updates callers to
call key_lookup() followed by nvme_tls_psk_validate_key().

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 62a594b8ab9bf..55710558b4ea7 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int sta=
tus, key_serial_t pskid)
>  		goto out_complete;
>  	}
> =20
> -	tls_key =3D nvme_tls_key_lookup(pskid);
> +	tls_key =3D key_lookup(pskid);
>  	if (IS_ERR(tls_key)) {
> -		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
>  			 qid, pskid);
>  		queue->tls_err =3D -ENOKEY;
> -	} else {
> -		queue->tls_enabled =3D true;
> -		if (qid =3D=3D 0)
> -			ctrl->ctrl.tls_pskid =3D key_serial(tls_key);
> +		goto out_complete;
> +	}
> +	ret =3D nvme_tls_psk_validate_key(tls_key);
> +	if (ret) {
>  		key_put(tls_key);
> -		queue->tls_err =3D 0;
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
> +			 qid, pskid);
> +		queue->tls_err =3D ret;
> +		goto out_complete;
>  	}

[Severity: Medium]
Can assigning ret directly to queue->tls_err prevent reconnect attempts from
stopping on revoked or expired TLS PSKs?

Previously, nvme_tcp_tls_done() mapped all lookup errors to -ENOKEY.  Now
nvme_tls_psk_validate_key() calls key_validate(), which returns -EKEYREVOKED
for revoked keys and -EKEYEXPIRED for expired keys.

When that error propagates to nvme_tcp_reconnect_or_remove(),
nvmf_should_reconnect() only stops retries for -EKEYREJECTED and -ENOKEY, so
the host keeps rescheduling reconnects instead of removing the controller.

Because nvme_tcp_consume_tls_record() returns -EKEYEXPIRED for TLS KeyUpdate
records where reconnect is wanted, normalizing validation failures to -ENOK=
EY
in nvme_tcp_tls_done() would avoid conflating the two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D3
