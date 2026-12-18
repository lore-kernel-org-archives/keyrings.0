Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601361;
	b=3ER7YsNh/jQyu6h22JojceUEgvziHq24K+q8e/1O4xdGPZqk4nHG6SP+J2NIZyaPpYO3
	 RPMmwtIM1idVGHjjd4k17iYwFWZCT+WTvSYXkDeu0ZA1j+TeRmAM2vocE25QJ3P5MVC14
	 4fnFFu3DCvY14S06IzciXHSRRzSJ+zVvmuCtS5rHQT//DsMGusbhLGS7pZRt1Fz/GGLQL
	 5Ywl8ykjFwQ5La2RN/FtIHCbQqUrfFgpehcqIWFbHMbcGjgP1B3q/aattvEQlu/xhaBK1
	 JPU4ZiLCo6ij0xhhszUP8cgeixFzAwM5wjDoaVa9Vj0vl2ffJCSuJCULr8NtmjpQa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dET+lsW1G2MzvvQJHXsfwL9UAMaBTuayk9LrmkIQqp0=;
	b=JqptZwBzWWlfls0Vg6sRtxeHFOoiCQwpedB5jP6VD5Se9NUHspe8OJoWLE4UqY2DuvAG
	 9qPz3RVuCNBw7ETJDw/ad2/CBLHTvMH9U5TZfzrTqZTEjyKUBnrfrqRh5UnRgY/NGCdab
	 qS7FXTzb//2YmwCCfTGhodP0b2e3Iv2mQHyMOajXOHo7wE0g50/pttgLAXuFfdfR56B32
	 7KvFrWP+NdHT1I5rUq1B2FBz81b9z795zbWFHXUCXOPvb3RqwRe5al53hT5e1BFaNSQjI
	 tNTLcXXdrU2GYNPeMVH5+o+bKouIe8vYAnOWa2MRW9oMwbCEFD783AbgktqZUJ0zO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxWTAlNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82ABA606A334
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 13:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxWTAlNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668891F000DB;
	Fri, 18 Dec 2026 13:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601361;
	bh=dET+lsW1G2MzvvQJHXsfwL9UAMaBTuayk9LrmkIQqp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxWTAlNw4dfSg7kS2Z8+lYTfxT34Z79qC8E6FV8ZxoGMoTxH80rhxgPh+rD1Zz2A5
	 KHtaGoIUGSXSGHlGlb0SI9voS4FvIcLOnr44kDv050WAmcZeCCsU5Ch/Ir6/6Od4JT
	 wzhtlG8JmTwpKXAA5uwldiQiriU6s36X2Wl3u4IJwuy5QU6s42EhavAJKXnRJmqVA0
	 6XHBtzf1AqZfN/tVENkearzHz5j4TzQYEI55j8KscLpg9ajU/Vbd8sVZDDiBqgSIiq
	 8Jku0T2jtBs4UxJOlWYwLW4SQWyLyQ0yS4Gol7YD6+F252H1ppsrWo92k3yeSpaSL+
	 2+AsE1D0v6YlA==
Message-ID: <sashiko-outbox-277809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/11] nvme: parse dhchap keys during option parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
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
Date: Fri, 18 Dec 2026 13:42:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme: kxchap sysfs serial format diverges from sibling attrs and
  ABI doc
--

commit e523b27feb5cb7841b9c3bbf8f9c6181c25cac4f
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit moves DH-HMAC-CHAP secret parsing into fabrics option parsing by
creating a dhchap key stored in struct nvmf_ctrl_options, and adds
kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the key
serials.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..eb1cf2acf72f9 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -183,6 +184,25 @@ Description:
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> =20
> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
> +Date:		December 2026
> +KernelVersion:	7.4
> +Contact:	Hannes Reinecke <hare@suse.de>
> +Description:
> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
> +		of the key containing the DH-HMAC-CHAP secret for this controller.
> +		Reading returns an empty string if not set or an error code
> +		if the key is invalid.
> +
> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
> +		of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Same format as dhchap_key.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 3239d402a443f..313ddce553154 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

> +static ssize_t kxchap_host_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->host_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> +
> +static ssize_t kxchap_ctrl_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->ctrl_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}

[Severity: Low]
Should kxchap_host_key and kxchap_ctrl_key match the format of tls_key and
tls_configured_key, or document the 0x prefix explicitly?

Both kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n",
while sibling tls_key_show() and tls_configured_key_show() emit bare
"%08x\n" matching /proc/keys.  Documentation/ABI/stable/sysfs-nvme does not
mention the 0x prefix and refers to a non-existent dhchap_key attribute.

Later commit "nvme-auth: distinguish between generated and pre-provisioned
keys" fixes the dhchap_key reference and adds store handlers using
kstrtos32(buf, 0, &key_id), which relies on the 0x prefix under base 0, so
documenting the 0x prefix in sysfs-nvme would avoid stable ABI ambiguity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D9
