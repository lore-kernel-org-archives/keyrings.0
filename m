Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733806;
	b=5PFcZrEC5NWb7fRQmr/H+Mk8vv9or0Nh5rLJK6yDaXOqeOcinBQBgYyBbSYkQ39RLwA/
	 yy4Y6GfHVo9yUB1TxMffZieg99zDKCu4Zd/q/sNj7bj6ES3pq0bkkHC3rzpdrWIlUuFKT
	 03dOBewMAFkKDhSsX6jKAN5mUvSDPqFWI+JUAZsmeKNjy+uGe6B/DJ7lZf6QvaVh93IPh
	 sd3/r3ImIPZi3OVKxFm2h/ESMS27qUBfhT1DRDWwmSANruAs2Md9Qd0uvPwridYPGhzFW
	 7c2A/iA9wY/kPFHu1lkc4PmXA8apo7ufiCEDVTPlY9NY4OsZwhfNHVMZY2zVKLKcKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kovyAybdX4ca4rszPoTS5SFDMGfaW5bB0uHL6ohn7mY=;
	b=RZMTpN9maMIN0/kVpWbu/jrEKACg/22fNmEjmTN0RtVf/rgCZaEyJLAInKSk+994jLUi
	 Xs0B9uxBrIkI71mFXvQKZ8fbsgk6ENCYow0LnqCRUiAGzm+e4rKvMjEs3kssO6OJh7kVW
	 0SaAfFUdmy3PAAngdgHA2nkZ4p1OJ5O/DPGgFd+eZWOG0Z10o4FdSWpSw/zboFRgatAsT
	 NGDX/wkkt3v+05Mq8BAoM81yddJxTMJR4rFDlwwQAkcwDek5VDPLv6xtp/iwPardlaoGz
	 5hH013ULzGaAtWzLjnXPVuk3cNNaWR/idVAMZ8Y+UwNicndBbh3Ycpdqc5QrimPITow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXpurE1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970AF606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXpurE1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE141F0092B;
	Tue,  8 Dec 2026 12:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733806;
	bh=kovyAybdX4ca4rszPoTS5SFDMGfaW5bB0uHL6ohn7mY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dXpurE1Pk6NX13ZzEHNpJ8HN/E3z+e8Jym3rTdgm6EDYAhoY2du9oiVOfB6gh/HRB
	 uRFpcv0DRJNQZayKwDdjizvmaEWIizkUBoFXgT9BIyx6TrZ0Rv+ddooYUW3dpUqiwd
	 vPfZM0QioMWee0eR+88irBln/m84jjcfEVCdxDk8lK1a44aKG1JwVNxU7799p1k7Nm
	 5/5DP0bETRALkZny5xwVaHQMZM9kaBhDFUCaaoXpZ3W5lPvJHMJrAUnM3IGjMK9IDJ
	 HY5D/3bCm/eR7BNGqJxX+fkzttN/lMqLK5HDe05ivz8e/sIIPmO5TXY0+FhnK5Rsac
	 NXHm2LqfUuJLg==
Message-ID: <sashiko-outbox-256491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:43:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nvme: nvme_auth_init_ctrl() discards ctrl_key validation
  error code
- [Medium] nvme: plaintext DH-HMAC-CHAP secrets logged via pr_debug()
- [Low] nvme: inaccurate ABI metadata and missing output format in
  sysfs-nvme
- [Low] nvme: nvme_dhchap_validate_key() stub returns 0 when disabled
- [Low] nvme: data race on ctrl->host_key and ctrl->ctrl_key in sysfs
  store
--

commit 3b93f80dfb65899cceb2f672224717a73f017b0a
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into keyring keys during fabrics
option parsing, storing key serials in struct nvmf_ctrl_options instead of
the plaintext secrets.  It also adds dhchap_key and dhchap_ctrl_key sysfs
attributes to expose those key serials.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..725499309ab4d 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  		sqsize: Shows the submission queue size for this controller.
> =20
>  What:		/sys/class/nvme/nvmeX/dhchap_secret
> +What:		/sys/class/nvme/nvmeX/dhchap_key
>  What:		/sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:		/sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:		June 2022
>  KernelVersion:	6.0
>  Contact:	Hannes Reinecke <hare@suse.de>
> @@ -176,10 +178,18 @@ Description:
>  		Writing must use the "DHHC-1:" key format and triggers
>  		re-authentication.
> =20
> +		dhchap_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP secret for this controller.
> +		Reading returns "none" if not set.
> +
>  		dhchap_ctrl_secret: Shows or sets the controller
>  		DH-HMAC-CHAP secret for bidirectional authentication.
>  		Same format as dhchap_secret.
> =20
> +		dhchap_ctrl_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Reading returns "none" if not set.
> +
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.

[Severity: Low]
Should dhchap_key and dhchap_ctrl_key have their own stanza with the current
Date and KernelVersion instead of sharing the June 2022 / 6.0 stanza?

Also, the descriptions omit the 8-digit hex format (%08x) used for the key
serials, and none of the four entries document the "<invalidated>" output
emitted when key_validate() fails.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 16adcda9a951a..02eaf947b1492 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c

[ ... ]

> +	if (ctrl->opts->dhchap_ctrl_key) {
> +		ctrl_key =3D key_lookup(ctrl->opts->dhchap_ctrl_key);
> +		if (IS_ERR(ctrl_key)) {
> +			pr_warn("dhchap ctrl key %08x not present\n",
> +				ctrl->opts->dhchap_ctrl_key);
> +			key_put(host_key);
> +			return PTR_ERR(ctrl_key);
> +		}
> +		ret =3D nvme_dhchap_validate_key(ctrl_key);
> +		if (ret) {
> +			pr_warn("dhchap ctrl key %08x invalid\n",
> +				key_serial(ctrl_key));
> +			key_put(ctrl_key);
> +			key_put(host_key);
> +			return -EKEYREVOKED;
> +		}
>  	}

[Severity: Medium]
Should this return ret instead of hardcoding -EKEYREVOKED?

nvme_dhchap_validate_key() can return -ENOKEY, -EKEYEXPIRED, or
-EKEYREJECTED in addition to -EKEYREVOKED, so discarding ret misreports
wrong-type or expired controller keys (unlike the host_key check right
above, which returns ret).

[ ... ]

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 1f732ea2fd0c8..fdf0473ed2560 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c

[ ... ]

> +	if (host_secret) {
> +#ifdef CONFIG_NVME_HOST_AUTH
> +		pr_debug("lookup dhchap host secret '%s'\n", host_secret);
> +		key =3D nvme_auth_extract_key(host_secret, strlen(host_secret));
> +		if (IS_ERR(key)) {
> +			ret =3D PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using dhchap host key %08x\n", key_serial(key));
> +		opts->dhchap_key =3D key_serial(key);
> +		key_put(key);
> +#endif
> +	}
> +	if (ctrl_secret) {
> +#ifdef CONFIG_NVME_HOST_AUTH
> +		if (!opts->dhchap_key) {
> +			ret =3D -EINVAL;
> +			goto out;
> +		}
> +		pr_debug("lookup dhchap ctrl secret '%s'\n", ctrl_secret);
> +		key =3D nvme_auth_extract_key(ctrl_secret, strlen(ctrl_secret));
> +		if (IS_ERR(key)) {
> +			ret =3D PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
> +		opts->dhchap_ctrl_key =3D key_serial(key);
> +		key_put(key);
> +#endif
> +	}

[Severity: Medium]
Can these two pr_debug() calls leak the plaintext DH-HMAC-CHAP host and
controller secrets into the kernel log?

With dynamic debug enabled on nvme_fabrics, the raw pre-shared secrets are
written to dmesg on every controller connection, where unprivileged local
users (when kernel.dmesg_restrict is 0) or log collectors can read them.
The following pr_debug() lines already log the key serials safely.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index f42639bdd0bf5..1dcf1bcb5d4c8 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

>  static ssize_t dhchap_secret_store(struct device *dev,
>  		struct device_attribute *attr, const char *buf, size_t count)
>  {
>  	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> -	struct nvmf_ctrl_options *opts =3D ctrl->opts;
> +	struct key *key, *old_key;
>  	char *dhchap_secret;
> +	size_t len;
> =20
> -	if (!ctrl->opts->dhchap_secret)
> -		return -EINVAL;
> -	if (count < 7)
> +	if (!ctrl->host_key || !count)
>  		return -EINVAL;

[ ... ]

> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key =3D ctrl->host_key;
> +	if (old_key && key_serial(old_key) =3D=3D key_serial(key)) {
> +		dev_warn(ctrl->device, "using existing key %08x\n",
> +			 key_serial(old_key));
> +		key_revoke(key);
> +		old_key =3D key;
> +	} else {
> +		ctrl->host_key =3D key;
> +	}
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);

[ ... ]

>  static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  		struct device_attribute *attr, const char *buf, size_t count)
>  {
>  	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> -	struct nvmf_ctrl_options *opts =3D ctrl->opts;
> +	struct key *key, *old_key;
>  	char *dhchap_secret;
> +	size_t len;
> =20
> -	if (!ctrl->opts->dhchap_ctrl_secret)
> -		return -EINVAL;
> -	if (count < 7)
> -		return -EINVAL;
> -	if (memcmp(buf, "DHHC-1:", 7))
> +	if (!ctrl->ctrl_key || !count)
>  		return -EINVAL;

[ ... ]

> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key =3D ctrl->ctrl_key;
> +	if (old_key && key_serial(old_key) =3D=3D key_serial(key)) {
> +		dev_warn(ctrl->device, "using existing ctrl key %08x\n",
> +			 key_serial(old_key));
> +		old_key =3D key;
> +	} else {
> +		dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
> +				key_serial(old_key));
> +		key_revoke(old_key);
> +		ctrl->ctrl_key =3D key;
> +	}
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);

[Severity: Low]
Can concurrent writes to dhchap_secret or dhchap_ctrl_secret from separate
open file descriptors cause a data race on ctrl->host_key and ctrl->ctrl_ke=
y?

kernfs only serializes writes per open file, so one writer can read
ctrl->host_key or ctrl->ctrl_key unlocked at entry while another updates it
under ctrl->dhchap_auth_mutex, triggering KCSAN reports.  Checking the
immutable ctrl->opts->dhchap_key and ctrl->opts->dhchap_ctrl_key instead
(or moving the check under dhchap_auth_mutex) avoids the race.

[ ... ]

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index 388200a8608db..caf652af13e69 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h

[ ... ]

> @@ -37,6 +38,10 @@ static inline u8 nvme_dhchap_psk_hash(struct key *key)
>  {
>  	return 0;
>  }
> +static inline int nvme_dhchap_validate_key(struct key *key)
> +{
> +	return 0;
> +}
>  #endif

[Severity: Low]
Should this stub fail closed by returning -EKEYREJECTED (or -EOPNOTSUPP)
instead of 0?

Returning 0 indicates that key passed validation, which would cause any
caller built without CONFIG_NVME_KEYTYPE_DHCHAP to accept NULL, revoked, or
wrong-type keys.  The sibling nvme_tls_psk_validate_key() stub in this
header returns -EKEYREJECTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D8
