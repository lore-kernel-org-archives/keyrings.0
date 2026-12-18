Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587582;
	b=b27nT7MKUuP6EXyQhPc0FJ/0uyou/QbXsqdNAO44qtGLPsE9R3ffpUJrEdyYsJL61/z7
	 DGnfZR+DjwVDZqYn37NEELdn5QVQIb3sHrMV80duC2MmFtSUyVLVIcz3QPtsDMhdCIy+/
	 lTukKy22ODiNs+6oNVTGuGOkF8A4uR5u+xrrxF0KZjLczu447msZQvCfOxKHkhqF+1h1U
	 4LGHLpPZAE69ncKK2rZW/6DioIG7xo2ttsfJKAQJQP/dyTGFa5UBRM73F5kHxtT4TJx9Y
	 8hS0vwhs2h1CHPgetV2E5/3Y1phGdYucA+/qrNIMuWn3cDWaPdC0npRinu32uK24Q1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GCi9diDthqwGdVomgdROLCMvQecgLphx6r/+O70WgFs=;
	b=JwOk0rMzfwcT2PTe8oialhu5wCyzfb6DivYK439g/Dk9Jp8PZnJ803TRp7ManpOMqOLc
	 n+X67EtbifQWiSHmF8k3h5otn87u95VVIpNW6kRPKPqtjjxfHUkBqMtsQdngDEjxFalhB
	 wgHw7mfbcvlJ+iR+j7ApbW2KHw64kFFYtmM/c1MvCgBZgLqDfL7i4JPQNpywek/jlEoOA
	 9qNJSdLEbNM3q2+GrmXZ5LuDVFN4zSN6r40+m82qu4r8b+BFthUQlCZ9qoNkIhxjJ4pQi
	 mRvJ8Iqbg6DqMKtS4n+xmHYYafQ2mxjwsvHzMB4g7IlWV+U9+W0ly+8+8oH/cO3zbcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGu0IekS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5231606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 09:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGu0IekS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73D6D1F000D9;
	Fri, 18 Dec 2026 09:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587582;
	bh=GCi9diDthqwGdVomgdROLCMvQecgLphx6r/+O70WgFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mGu0IekSF7u5l9s+PLiHGRQslFDQ3dnWLgpfEpZITD9NVXYgr8fVZKEPcnF7Jm9tx
	 vWCX3sQBCMR77biv4hIRYIap1S+q7DpKW3C6wKPbfBJxDn5iCv79drq60SnzYX98xP
	 eW8DiFnFbF8jxixtUmugLCGUJWsSrLlIgLfGF5GbNYBkEjcqyMNMuMLdYZTnMyyJ7l
	 zAkYVLuPTpmv5VfQEd1vD/QmpVStNck474b4SZ2NMVYYE8g+roLI+pk7PBI/9asmTq
	 ApqvstFaFqgy4in4QxohXE8TBNd595LaD0AK5ZFHmbt53wmEvFfEhty3XOG+1XUxry
	 aSopr5eXEMMvg==
Message-ID: <sashiko-outbox-277238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/11] nvme: parse dhchap keys during option parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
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
Date: Fri, 18 Dec 2026 09:53:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-auth: uninitialized keyref logged in
  nvme_dhchap_psk_create()
- [Low] nvme: initial DH-HMAC-CHAP key retained in opts after sysfs
  secret rotation
--

commit a334131da554c5d433bfdfd4389f77b7d9d3aea5
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into dhchap keys during fabrics
option parsing and stores key references in struct nvmf_ctrl_options
instead of plain secret strings.  It also adds kxchap_host_key and
kxchap_ctrl_key sysfs attributes to display the key serials.

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 54c52043663d3..e14c6b828fac3 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c

[ ... ]

> @@ -1121,6 +1114,41 @@ static int nvmf_parse_options(struct nvmf_ctrl_opt=
ions *opts,
>  			pr_warn("failfast tmo (%d) larger than controller loss tmo (%d)\n",
>  				opts->fast_io_fail_tmo, ctrl_loss_tmo);
>  	}
> +
> +	opts->host =3D nvmf_host_add(hostnqn, &hostid);
> +	if (IS_ERR(opts->host)) {
> +		ret =3D PTR_ERR(opts->host);
> +		opts->host =3D NULL;
> +		goto out;
> +	}
> +
> +	if (host_secret) {
> +#ifdef CONFIG_NVME_HOST_AUTH
> +		key =3D nvme_dhchap_psk_create(host_secret, strlen(host_secret));
> +		if (IS_ERR(key)) {
> +			ret =3D PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using dhchap host key %08x\n", key_serial(key));
> +		opts->dhchap_key =3D key;
> +#endif
> +	}

[Severity: Medium]
Does calling nvme_dhchap_psk_create() here (and in dhchap_secret_store() /
dhchap_ctrl_secret_store()) log an uninitialized stack value on error?

drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
	...
	key_ref_t keyref;
	...
	if (IS_ERR(key)) {
		pr_warn("failed to create dhchap psk '%s', error %ld\n",
			description, PTR_ERR(keyref));
		goto out_free;
	}

	/* instantiate it and link it into the target keyring */
	ret =3D key_instantiate_and_link(key, data, data_len, NULL, NULL);
	if (ret < 0) {
		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
			description, PTR_ERR(keyref));
		key_put(key);
		key =3D ERR_PTR(ret);
	}
	...
}

keyref is never assigned, so any malformed DH-HMAC-CHAP secret fails in
key_instantiate_and_link() (now that the upfront "DHHC-1:" check is gone)
and passes uninitialized stack memory to pr_warn().  This is undefined
behavior and leaks a stack word into dmesg instead of PTR_ERR(key) or ret.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 76692a000023b..dcc7b657af4e6 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

>  static ssize_t dhchap_secret_store(struct device *dev,
>  		struct device_attribute *attr, const char *buf, size_t count)

[ ... ]

> +	nvme_auth_stop(ctrl);
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key =3D ctrl->host_key;
> +	if (old_key) {
> +		/* invalidate old per-controller key */
> +		if (key_serial(old_key) !=3D key_serial(ctrl->opts->dhchap_key)) {
> +			dev_dbg(ctrl->device, "invalidate host key %08x\n",
> +				key_serial(old_key));
> +			do_invalidate =3D true;
> +		}
> +	}
> +	ctrl->host_key =3D key;
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	kfree_sensitive(dhchap_secret);
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>  	flush_work(&ctrl->dhchap_auth_work);
> =20
> -	if (host_key) {
> -		key_invalidate(host_key);
> -		key_put(host_key);
> +	if (old_key) {
> +		if (do_invalidate)
> +			key_invalidate(old_key);
> +		key_put(old_key);
>  	}
>  	return count;
>  }

[Severity: Low]
When rotating the secret for the first time via dhchap_secret_store(),
should the initial key in ctrl->opts->dhchap_key also be invalidated and
released (and similarly for ctrl->opts->dhchap_ctrl_key in
dhchap_ctrl_secret_store())?

On the first rotation, old_key matches ctrl->opts->dhchap_key, so
do_invalidate stays false and key_put(old_key) only drops the refcount
from 2 to 1.

Because opts->dhchap_key is never replaced or used again after
nvme_auth_init_ctrl(), the superseded initial secret stays valid and
un-wiped in kernel memory until nvmf_free_options(), whereas previously
it was wiped immediately with kfree_sensitive() and invalidated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D9
