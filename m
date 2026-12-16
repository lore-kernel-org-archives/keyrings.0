Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423393;
	b=BjkXy9uonIDrQJs1VHNtGqqnma66t1wc1uico7O5wJKw/xkzYLTKvTBjRz/E2Y2JwdV0
	 1Zf0hTXQHdXCFBvWM2KtGZYSAB9mlbJh/omM0SJxt8yGziWrpcqxta5dFiUilyEicOEOg
	 X2S5V2WFQ+Og7qczWKqXX++N426WI58dd2ob+7rKtvyiP7fliud5nMSc/wl135o3ethI/
	 D0LjTteMnk5catGCRXaqlZzIGNxKwJXM0GnQ0ulHqYrUT4qvNNVPHRsaTDLXQHxvb6tgG
	 3tCW5KllbmPVdmHU/E6/HmFO86LJR48rbbqc4gNBLbiosgoaMoIU79aLICd28crQwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5eKPwcK3GzknQd1xmZxl/OlT8PoKfOQox7IpujBIvJw=;
	b=yYpBqdLELuLeZ5w5VNgffY3jzzY7MJLLjEa0zwzoLTlwJ1TzOCgZOYSJvWyTJTwbUqHg
	 b9GRk66XIeQvfZ9mOXLghq5RCDjOgyZXdg0hyBA7pq5Eoch6KCLi7VFuSmJUdXqtbdRiA
	 +J3Jfpg6a5LKPXOM20uHCJ3vfAL3rOIMyhOB+IITENkWlWCOdvsP4MQiP7PLi7uXfZYxB
	 H0rykw55WEonybsAO0vj9CdEH8kxNT7v/bi+438rRt3FkG14dSpj+2LjQeG5VH8cpH4UQ
	 +fMgMt+d+MUYZErwf4n0ucWHiIDWI5xERuLp12rNoo5m0qO0gU0w7r+TW4RLp4tA5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A954W35h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2C5606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A954W35h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4E061F00936;
	Wed, 16 Dec 2026 12:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423393;
	bh=5eKPwcK3GzknQd1xmZxl/OlT8PoKfOQox7IpujBIvJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A954W35hjpcMXc7mbjJtk+qb2Vom/TSfIKzARN4NSNJHg5yjCgKpiN/IFTEVT93ei
	 RQ8uUIYtwJq4UIze7uJJPcacd1Vdod0qW7Gpiz1xUSslBuauc3hwqQrVzW+y6wLBFg
	 K2KsiSpq2vYX9s0nbOENPk+GyMASkZL7Qspr2JHn+VrcCV6kZJGUJF9qWD58/78TGc
	 X2rYOJKK7jc146AmW90a4PS0AgS4UgJi5CqD1mII+1uyhB19gXvveW5gU1x2xF3c3O
	 70XGBKd33jq++yJ6Zlo/qM+OBApeYY2OOE90CVCqK6Dd79fA6+JYQCIPtHOfRzZ7JK
	 y8dSNVWp8/Mzg==
Message-ID: <sashiko-outbox-272994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-3-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-3-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:16:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme-fabrics: nvmf_parse_key() rejects valid keyrings on
  NVMF_OPT_KEYRING
- [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
  expired TLS PSKs
- [Low] nvme-keyring: commit message omits material behavioral changes
  in diff
--

commit b32a4b66f51c9e8fa4adf1c50dbad1851a01276a
Author: Hannes Reinecke <hare@kernel.org>

> nvme-keyring: drop nvme_tls_psk_revoked()
>
> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
> and implement nvme_tls_psk_validate_key() to separate lookup from
> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
> function can be dropped, and callers use key_lookup() followed by
> nvme_tls_psk_validate_key().
>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

[Severity: Low]
Should the commit message also describe the behavioral changes in this
patch?  In addition to separating lookup from validation, the diff stops
reconnect retries on -EKEYREVOKED in nvmf_should_reconnect(), restricts
key->type to &nvme_tls_psk_key_type in nvme_tls_psk_validate_key(), and
propagates the exact validation error into queue->tls_err in
nvme_tcp_tls_done() instead of mapping failures to -ENOKEY.

[ ... ]

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 5ed91557f0706..54b934b9eb3b4 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c

[ ... ]

> @@ -660,17 +662,25 @@ static struct nvmf_transport_ops *nvmf_lookup_trans=
port(
>  static struct key *nvmf_parse_key(int key_id)
>  {
>  	struct key *key;
> +	int ret;
> =20
>  	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
>  		pr_err("TLS is not supported\n");
>  		return ERR_PTR(-EINVAL);
>  	}
> =20
> -	key =3D nvme_tls_key_lookup(key_id);
> -	if (IS_ERR(key))
> +	key =3D key_lookup(key_id);
> +	if (IS_ERR(key)) {
>  		pr_err("key id %08x not found\n", key_id);
> -	else
> -		pr_debug("Using key id %08x\n", key_id);
> +		return ERR_CAST(key);
> +	}
> +	ret =3D nvme_tls_psk_validate_key(key);
> +	if (ret < 0) {
> +		pr_err("key id %08x invalid\n", key_id);
> +		key_put(key);
> +		return ERR_PTR(ret);
> +	}
> +	pr_debug("Using key id %08x\n", key_serial(key));
>  	return key;
>  }

[Severity: High]
Does this reject valid keyrings passed via the keyring=3D<id> option?

nvmf_parse_options() calls nvmf_parse_key() for both NVMF_OPT_KEYRING
and NVMF_OPT_TLS_KEY.  Keyrings have key->type =3D=3D &key_type_keyring, so
nvme_tls_psk_validate_key() now rejects them with -EKEYREJECTED and
breaks /dev/nvme-fabrics connects that specify keyring=3D<id>.

Conversely, passing a TLS PSK serial to keyring=3D<id> now passes
validation and stores a non-keyring key in opts->keyring.  Validating
keyring options against key_type_keyring and using
nvme_tls_psk_validate_key() only for NVMF_OPT_TLS_KEY would avoid both
problems.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 62a594b8ab9bf..55710558b4ea7 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -2028,6 +2028,7 @@ static void nvme_tcp_tls_done(void *data, int statu=
s, key_serial_t pskid)
>  	struct nvme_tcp_ctrl *ctrl =3D queue->ctrl;
>  	int qid =3D nvme_tcp_queue_id(queue);
>  	struct key *tls_key;
> +	int ret;
> =20
>  	dev_dbg(ctrl->ctrl.device, "queue %d: TLS handshake done, key %x, statu=
s %d\n",
>  		qid, pskid, status);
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
Can propagating -EKEYEXPIRED here cause reconnect loops on an expired
TLS PSK?

nvme_tls_psk_validate_key() calls key_validate(), which returns
-EKEYEXPIRED once a key reaches its expiry time.  Because
nvmf_should_reconnect() only stops retries for -EKEYREJECTED,
-EKEYREVOKED, and -ENOKEY, an expired PSK will keep triggering
reconnect attempts up to max_reconnects (or indefinitely when
ctrl_loss_tmo is -1).

Since nvme_tcp_consume_tls_record() also returns -EKEYEXPIRED on
TLS_HANDSHAKE_KEYUPDATE where a reconnect is expected, mapping expired
PSK validation failures to -ENOKEY in nvme_tcp_tls_done() would stop
pointless retries without breaking KeyUpdate recovery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D3
