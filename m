Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733997;
	b=UF9PrAOZWQaXu/oxEp9TxnVY++FgEbUYQxofwHXgPitAcf1wTylKttN9Avi6sYAlB9nB
	 dRhwUjO399/k/MnmKB3PyIVaZM4mJBtv15gr05w3oc/rHvgRO52+YVQKRqEmkpzeGQaPE
	 LWtIoejGf087FKcE/qF/7Rbw3FQpjcZbfsqQpGKb7A2bSEVBzUW5nYAGDHQr2ayOSWbfD
	 UfuGpqamHMwJJcwS259LfoIdOG/XDyNCi9VuavvOK/JzcTY7EZ+w54Rp74DLku7QstZXJ
	 Xcp05Hpi4U8Mulufh5mmPKb0IOOaq7mNtN/UC8XMOxR6zNba4hjSakcbx3Mo0AEF4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TBBCNx8+rZ2EW3FXT3foZnhzdnHByuV8j9AaobGkMxM=;
	b=LCFTFjkAXmO+H0kjhP0DfexnPB+gCHK4eZrwcwnGRHHY58Fdc9m69ibcixgSxfVBnsYo
	 kzNgv20xopTRKE0Q4U5nbBEqYKaSHJMrUt2UkAB4oyAD2yjXQvAtg8+bjaGmUbIDlzJLX
	 K4GrxGabkLhIUYabCfpGECTmUOeWEKIjeNX/r9gi5gVtGvfzW0segmHENL6XcHHxuSnN1
	 4R+tTDg11JS5SPNDHsDzacsBsIZ7L/MQUT3wSnH9JZWPhFp1lDQZTWOuRH2CSK/9+wbWD
	 L+Sgop2jzhD6bSPtgrGvhHzrQk6ZantxMy4EgaKHucQXsWWekdQj2JKraQ7SzRCly7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIx2ClMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80402606A681
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIx2ClMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEF381F00A10;
	Tue,  8 Dec 2026 12:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733997;
	bh=TBBCNx8+rZ2EW3FXT3foZnhzdnHByuV8j9AaobGkMxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIx2ClMrdKyq0I00r1xW8pJTYxb0Oe04/h2KlfDMmpCHKYHaOf3grODRIG4y8ezDT
	 KL7WmLeoxOXeT5UyufqV3pi9Kp2Yp80DRDf+Q+oHBObUGlJI0OfuT6aGjfA7TEmuNI
	 cGpZVMqoUAov9FsfTWCi1x1tnW/ZugeCjPTTEWy4+lb9P2+jtWyx/vdpsIDpfNWtue
	 b6Yvv99JyUTUOzW+Vg6eKbz7AksmzFVsWP1NIY2jgQo2jvoBMuybvB+QQ4MqgyGM7Z
	 oU1cEqzevUjiTAE+zWvjir4GPDuso0E1M8RTfC1MWEyUi+N0WP8RgNIB6STa2haHV8
	 8kb8aJN0zdsOw==
Message-ID: <sashiko-outbox-256500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/15] nvme-auth: wait for authentication to finish
 when changing keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:46:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-auth: missing key_put() in nvme_auth_extract_key() leaks
  key ref
- [Low] nvme: missing Fixes trailer for commit f50fff73d620
--

commit 921cf529eec9aaea232679ad63b6284c0f70b221
Author: Hannes Reinecke <hare@kernel.org>

> nvme-auth: wait for authentication to finish when changing keys
>
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authenticati=
on
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>

[Severity: Low]
This looks like a bug fix for concurrent key updates during
re-authentication.  Should this include:

  Fixes: f50fff73d620 ("nvme: implement In-Band authentication")

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 768e167cb283c..47e36e1f37c6e 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -892,7 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> -
> +	flush_work(&ctrl->dhchap_auth_work);
>  	return count;
>  }

[Severity: Medium]
Does nvme_auth_extract_key(), called earlier in dhchap_secret_store() and
dhchap_ctrl_secret_store(), leak a struct key reference when validation fai=
ls?

drivers/nvme/common/auth.c:nvme_auth_extract_key() {
    ...
	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
		key =3D key_lookup(key_serial);
		if (!IS_ERR(key)) {
			if (!nvme_dhchap_validate_key(key)) {
				*generated =3D false;
				return key;
			}
		}
	}
	/* Check if @input is a key description */
	key =3D nvme_dhchap_psk_lookup(input);
    ...
}

In commit "nvme-auth: allow to specify the key by key serial", key_lookup()
acquires a usage reference on key, and nvme_dhchap_validate_key() does not
release it on error.

When an administrator writes a valid positive key serial for a non-dhchap or
revoked key, key is overwritten by nvme_dhchap_psk_lookup(), leaking the
reference and pinning the key in memory.  Calling key_put(key) when
validation fails would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D12
