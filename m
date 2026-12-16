Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423535;
	b=RIRmVHEP8qp9W7zNbkT9wvYJbK7mge6dv2CNh+yfLSamHTeNMTqGQaSwPDBG9fAEv3wQ
	 Fi3Kx32SUnwCx4oR6DwfrrDz1rEdS34AVbsX+2N2MwfLJ4RAtOY/cvD+l9Tmc2CfF4fWe
	 9rLir9pX8MaWJNHDhuiIYIpwMwm+fCgdQHjYnk3t4MnP/boQyYfQsUpKDKAORZUyQ4O3z
	 lTkI4RsLTEm03xTrzevsFZx2itYC41cQNj8s8iN5Vj9oGeohe7Ahnk73XsrYmzKgg1d8X
	 buuTjScrgRQaejYzChZ2xqWGqP4ZxdHoXPvmltczNXljnbk6reFpyvCPStvts0Go9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LUQk3CI1d5Sat5ejzmHYxhQiyH1ESxkzyTkVx02Fl7w=;
	b=IEXnUppElQclhnEcjL27wHfwxEpiQPL7ajPGB5K6nyZju/jWompxKlnk6kK9h0hXzx8u
	 OlC8+mHQWQOQEXhfcOY8/ynz1KGaiz4H/2uKjS2TurxeMHZWjd0C7tjAWkU4R50iUpPnB
	 bLJQdJObQ58nZQCjHAx3JWBbPc5foltpqT9FnwMmk4bi+x3HfX+kGOdTTlgIl5EAOzbBx
	 JFqGnNljsql2y/rGYWIESP3dV8YMOUH+esIfGgyn2WXl+EbLXjF1YkDbSIrkp8ZLzZONo
	 ZaHP4Sy3K6hQt0sP6VyKpfsKIh8HSgBUhSCqXUpBDCORmDbwQjW16hDoYRyqRhx+tTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjqc5I28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FD3606A327
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjqc5I28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE041F00936;
	Wed, 16 Dec 2026 12:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423535;
	bh=LUQk3CI1d5Sat5ejzmHYxhQiyH1ESxkzyTkVx02Fl7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cjqc5I289Kt1j9iNEdVCA7SMqK5fVnzfk0L5Z0L6p5UVS2YlrkRe9/usAHCJf7FvI
	 c4lxONSNPNN0w0m3jN6d/iAGimiGSM6I4XzjDhWicAXocw883ZLKwJIvYhTFsZy26b
	 TdIcRDK++MycawVE/XEIs1j4G/v2VAtB+gxyynC3RqX7bkmqapwcxXS6sL7Uvf/QT0
	 yEw0aYMIa7NlkZ09TGglGPULwTCI8d8EUAevulsogIDrDYFpyFtd9w84pMikZuyprw
	 5ciQnc/Ob6KmKZhddziVWJzvXEpo8ZWRd7QOUU84l8Em0IZY4exVF57CUQYY7H8HrB
	 ogX9ApoCdVwfg==
Message-ID: <sashiko-outbox-273002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/11] nvme-auth: wait for authentication to finish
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
In-Reply-To: <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:18:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-auth: nvme_auth_stop() moved after key swap in
  dhchap_*_secret_store()
- [Low] nvme-auth: missing Fixes trailer for commit f50fff73d620
--

commit 21daf0c8dc4ff7bfd4c0ec6789edaa94adc3f8b9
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
This fixes a bug where dhchap_secret_store() and dhchap_ctrl_secret_store()
returned without waiting for ctrl->dhchap_auth_work to finish.  Should this
include:

  Fixes: f50fff73d620 ("nvme: implement In-Band authentication")

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0a..6097a6795bba8 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -864,7 +863,9 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  		kfree_sensitive(dhchap_secret);
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
> +	nvme_auth_stop(ctrl);
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
> =20
>  	return count;
>  }

[Severity: Medium]
Does moving nvme_auth_stop(ctrl) after the key swap allow ctrl->host_key
and opts->dhchap_secret to be replaced while authentication is already in
progress?

ctrl->dhchap_auth_work can already be running when a sysfs write arrives,
for example after __nvme_complete_rq() queues it on NVME_SC_AUTH_REQUIRED:

CPU0                            kworker
dhchap_secret_store()           nvme_ctrl_auth_work()
                                  nvme_auth_negotiate(ctrl, 0)
                                    (admin queue uses old host_key)
  ctrl->host_key =3D key;
  nvme_auth_free_key(host_key);
                                  nvme_auth_negotiate(ctrl, 1)
                                    <-- I/O queue uses new host_key
  nvme_auth_stop(ctrl);

The same regression applies to dhchap_ctrl_secret_store(), where
ctrl->ctrl_key can change between nvme_auth_set_dhchap_reply_data() and
nvme_auth_dhchap_setup_ctrl_response() within a single handshake, and both
nvme_auth_negotiate() and nvme_auth_set_dhchap_reply_data() read the key
pointers without holding ctrl->dhchap_auth_mutex.  Mixing old and new keys
causes authentication to fail and interrupts I/O.

Because nothing serializes concurrent sysfs writers across the key swap and
flush_work(&ctrl->dhchap_auth_work), a second writer entering while the
first is waiting in flush_work() can also swap the key before reaching
nvme_auth_stop(ctrl).  In addition, nvmf_connect_admin_queue() and
nvmf_connect_io_queue() run chap->auth_work directly rather than through
ctrl->dhchap_auth_work, so nvme_auth_stop(ctrl) and flush_work() do not
synchronize with them.

Parsing the new key before nvme_auth_stop(ctrl) avoids disturbing active
authentication on invalid input, while stopping authentication and
serializing writers before replacing ctrl->host_key or ctrl->ctrl_key would
prevent mid-handshake key changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D5
