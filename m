Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440368;
	b=wnNol0UbIbOX5bew7sFVwLcnwdzHVMG9wAXchWqo+iodCp/IwtwOq6zfx82iCWH5Hh6E
	 bCoulpiN69ijSl2CKxDb8URZCbeHrHG95RL/HU49d3cS75FleQ8uJpxAr5un0x4FPt1Wr
	 ctV4dxpyYixaeaKvfxRrlpJLFabmscOcD79FIkq1RKsQZxf0ptCNiD0bECwtKIpkGDAHs
	 ZZdeWSjVOCbxGZxQTrRxxf27Vjwo6qBXmiTlV1C9EuMf2DUBMGTIafsVaMxL2kwWkWEhu
	 GykSHCGKLUz3B+ZRDm0ITjb5WNYYr+rDmN4g0m6+sHV7cpQBEVfjsn5a0rZTK4fDMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1cWG2fiFvgolj1yjp8vHQXBgbejNxYHtCtI5MWpub6k=;
	b=YfqkZVfkLLVfxBkxIwglfOeCGYsk5LEXUun7AsSgE5FRJXNsAsdopOx6zBK42RFyhMY5
	 ysoJFqfdrtQK2pwEzmXrg/2yCRv0QfO8SuG/nkSRwWGf4BD2WRD1pZBM0LQ1ULG/TAjNl
	 3eKp7aFjpbWqU6ZLKhKdrjA83N18DutKFc8YiN+wh5KeGLu+IKL+bFW8JKiMoizqOpMfa
	 ADda9TG/Su+sxHIXqpDZY9l7Ybxat5mtc4dFaE/v0EuQjRVU8al7sqvFR3d2STmZ3hbk/
	 gmB9mlLV74PMN2PaDDbgow5k+ryzogYp/ovtFwPG3xpJP060mFpdM3jUgn/YZJGoLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0Fv9cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A0F606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0Fv9cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8C21F01562;
	Wed, 16 Dec 2026 16:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440367;
	bh=1cWG2fiFvgolj1yjp8vHQXBgbejNxYHtCtI5MWpub6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PC0Fv9cpqrrFb/MF512dnEt8Hh+KkIC4JGbBC3Q34KnKVFrFhLAYUB4O6oh3j4Zg3
	 Xaowzqfy6CSyVySd5KDU2cMpH3W3qn+NA0nrEPAkbZuIh6oz7RDHuYP92GeVso3Amp
	 yXSDww1YOna7Wx29Q/U8VqrGrBCq0g2teS1AEguwFjKbIqHvPlgpxqSml5lGAmWIJC
	 BsrcoRIwV2/vqeylfAsJz1h1eIzLWeVFohZS7Khu9lifdttmYRTjMgvpcBGVEG45FG
	 e21ubzFrHieNYnQJDO9hbRM/a5jQMhUcYBUGwOvJPVZhl2OYNfW3jBSn8j10ws8X9l
	 AScpQxdoQKk1w==
Message-ID: <sashiko-outbox-273555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-11-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-11-2aa8028e00fa@kernel.org>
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
Date: Wed, 16 Dec 2026 16:59:26 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] nvmet-auth: unbalanced key_get/key_put in
  nvmet_auth_sq_free() causes UAF
- [Critical] nvmet-auth: NULL sq->ctrl deref and key refcount underflow
  in auth sq helpers
- [High] nvme-auth: NULL dereference in user_read() on revoked
  DH-HMAC-CHAP keys
- [High] nvmet-auth: unsynchronized ctrl key release in
  nvmet_setup_auth() causes UAF
- [High] nvmet-auth: cross-queue UAF on ctrl keys in nvmet_setup_auth()
- [Medium] nvme-auth: bare hex serial in dhchap_secret_show() breaks
  base-0 parsing
- [Medium] nvme-keyring: missing inline on !CONFIG_NVME_KEYRING
  nvme_keyring_validate()
- [Low] nvme-auth: ABI docs and commit log omit key serial
  sysfs/configfs changes
- [Low] nvme-auth: premature key creation before generated check in
  sysfs store
--

commit 49a142db6f25398433d25e957569294d722bd40a
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: distinguish between generated and pre-provisioned keys

This commit adds flags to distinguish auto-generated from pre-provisioned
DH-HMAC-CHAP keys on both the NVMe host and target, adds kxchap_host_key
and kxchap_ctrl_key fabrics connect options, and allows triggering host
re-authentication through sysfs for pre-provisioned keys.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 2602a4e32f9b9..e84822b70a0d7 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -191,13 +191,17 @@ Contact:	Hannes Reinecke <hare@suse.de>
>  Description:
>  		kxchap_host_key: Shows the key serial (in hexadecimal format)
>  		of the key containing the DH-HMAC-CHAP secret for this controller.
> -		Reading returns an empty string if not set or an error code
> -		if the key is invalid.
> +		Reading returns an empty string if not set or an error
> +		if the key is invalid. Writing the key serial of
> +		a pre-provisioned key triggers re-authentication with
> +		the current key contents; this allows to rotate a
> +		pre-provisioned key by updating the key contents.
> +		Writing is not permitted for generated keys.

[Severity: Low]
Should Documentation/ABI/stable/sysfs-nvme (for dhchap_secret and
dhchap_ctrl_secret) and Documentation/ABI/stable/configfs-nvmet (for
dhchap_key and dhchap_ctrl_key) also be updated?

Both stable ABI documents still describe those attributes as only reading
and writing "DHHC-1:" strings, whereas this patch makes pre-provisioned
keys return key serials on read, reject writes with -EPERM on host sysfs,
and accept numeric key serials on target configfs.  The commit message also
omits these read-back and write changes as well as the new
kxchap_host_key=3D and kxchap_ctrl_key=3D fabrics connect options.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index d1f57f715be0a..1653afb07036e 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -833,11 +833,15 @@ static ssize_t dhchap_secret_show(struct device *de=
v,
>  	down_read(&key->sem);
>  	ret =3D nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		count =3D key->type->read(key, buf, PAGE_SIZE);
> -		if (count > 0) {
> -			buf[count] =3D '\n';
> -			count++;
> -		}
> +		if (ctrl->host_key_generated) {
> +			count =3D key->type->read(key, buf, PAGE_SIZE);
> +			if (count > 0) {
> +				buf[count] =3D '\n';
> +				count++;
> +			}
> +		} else
> +			count =3D sysfs_emit(buf, "%08x\n",
> +					   key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);

[Severity: Medium]
Should dhchap_secret_show() and dhchap_ctrl_secret_show() format the key
serial as "0x%08x\n" instead of bare "%08x\n"?

kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n" (while
target configfs emits "%d\n"), and every key serial write parser uses base
0 (kstrtos32(..., 0, ...) or match_int()).  Bare "%08x" cannot round-trip
into those parsers: serials with hex digits a-f fail with -EINVAL, and
leading-zero or all-digit serials are silently misparsed as octal or
decimal.

> @@ -861,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, len);
> +	/* Only generated keys can be set via sysfs */
>  	key =3D nvme_dhchap_psk_create(dhchap_secret, len);
>  	if (IS_ERR(key)) {
>  		kfree_sensitive(dhchap_secret);
> @@ -868,6 +873,16 @@ static ssize_t dhchap_secret_store(struct device *de=
v,
>  	}
>  	mutex_lock(&ctrl->dhchap_auth_mutex);
>  	old_key =3D ctrl->host_key;
> +	/* Pre-populated keys have to be changed via 'kxchap_key' */
> +	if (!ctrl->host_key_generated) {
> +		dev_warn(ctrl->device, "cannot change pre-populated host key %08x\n",
> +			 key_serial(old_key));
> +		key_invalidate(key);
> +		key_put(key);
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		kfree_sensitive(dhchap_secret);
> +		return -EPERM;
> +	}

[Severity: Low]
Can dhchap_secret_store() and dhchap_ctrl_secret_store() check
ctrl->host_key_generated / ctrl->ctrl_key_generated before calling
nvme_dhchap_psk_create()?

Right now, writing a non-DHHC string (such as a key serial) to a
pre-provisioned controller returns -EINVAL from nvme_dhchap_psk_create()
instead of -EPERM, and writing a valid DHHC-1: secret transiently creates,
links, and invalidates a key in nvme_keyring just to return -EPERM.

[ ... ]

> +static ssize_t kxchap_host_key_store(struct device *dev,
> +		struct device_attribute *attr, const char *buf, size_t count)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *old_key;
> +	key_serial_t key_id;
> +	int ret;
> +
> +	if (!ctrl->opts->dhchap_key || !count)
> +		return -EINVAL;
> +
> +	ret =3D kstrtos32(buf, 0, &key_id);
> +	if (ret)
> +		return ret;
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key =3D ctrl->host_key;
> +	if (!old_key) {
> +		ret =3D -ENOKEY;
> +		goto out_unlock;
> +	}
> +	down_read(&old_key->sem);
> +	if (old_key && ctrl->host_key_generated) {
> +		/* Cannot update / refresh generated key */
> +		dev_warn(ctrl->device, "cannot change generated host key %08x\n",
> +			 key_serial(old_key));
> +		ret =3D -EPERM;
> +	} else if (key_serial(old_key) !=3D key_id) {
> +		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
> +			 key_id);
> +		ret =3D -EBUSY;
> +	} else {
> +		ret =3D nvme_dhchap_validate_key(old_key);
> +		if (ret)
> +			dev_warn(ctrl->device, "host key %08x invalid\n",
> +				 key_serial(old_key));
> +	}
> +	up_read(&old_key->sem);
> +out_unlock:
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	if (!ret) {
> +		/* Start re-authentication */
> +		dev_info(ctrl->device, "re-authenticating controller\n");
> +		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +		flush_work(&ctrl->dhchap_auth_work);
> +	}
> +	return ret ? ret : count;
> +}

[Severity: High]
Can revoking a pre-provisioned key cause a NULL pointer dereference in
user_read() during authentication or re-authentication?

Because pre-provisioned keys can be revoked from userspace (keyctl revoke),
user_revoke() clears key->payload.rcu_data0 to NULL while leaving
key->state as KEY_IS_POSITIVE.  kxchap_host_key_store() and
kxchap_ctrl_key_store() drop old_key->sem before queueing dhchap_auth_work,
and nvme_auth_transform_key() only checks key_is_negative(key) before
calling user_read():

drivers/nvme/common/auth.c:nvme_auth_transform_key() {
    ...
	down_read(&key->sem);
	if (key_is_negative(key)) {
		pr_warn("%s: key %08x invalid\n",
			__func__, key_serial(key));
		up_read(&key->sem);
		return -ENOKEY;
	}
	key_len =3D user_read(key, NULL, 0);
    ...
}

user_read() unconditionally dereferences upayload->datalen and panics the
kernel.  nvme_dhchap_psk_hash() similarly dereferences upayload without
checking for NULL, and skipping nvme_dhchap_validate_key() also allows
expired or dead keys to continue authenticating.

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6339ac3731ced..e359e41a93563 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -194,6 +217,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct =
nvmet_sq *sq, bool reset)
> =20
>  	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
> +		key_put(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
> +		key_put(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto out_unlock;
>  	}

[Severity: High]
Can this key-clearing path race with concurrent I/O queue authentication or
nvmet_auth_sq_free() and trigger a use-after-free on ctrl->host_key or
ctrl->ctrl_key?

nvmet_execute_auth_send() on qid 0 calls nvmet_setup_auth() holding only
sq0->auth_lock and shared nvmet_config_sem, while an I/O queue (qid > 0)
holds only its own sqN->auth_lock (or no auth lock during
nvmet_sq_destroy()).  Once configfs clears host->dhchap_key, ctrl->host_key
holds the final reference:

CPU0 (admin sq0)                  CPU1 (I/O sqN)
nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)
  nvmet_setup_auth()
    down_read(&nvmet_config_sem)
                                  nvmet_execute_auth_send()
                                    mutex_lock(&sqN->auth_lock)
                                    nvmet_auth_reply()
                                      nvmet_auth_host_hash(ctrl->host_key)
    key_put(ctrl->host_key)
      [refcount -> 0, key freed]
    ctrl->host_key =3D NULL
                                        nvme_auth_transform_key(key)
                                          down_read(&key->sem)  <-- UAF

The same lack of controller-level serialization also lets
nvmet_auth_sq_free() on sqN read a stale or replaced sq->ctrl->host_key
pointer, and lets ctrl->host_key become NULL between the check in
nvmet_auth_reply() and its dereference.

[Severity: High]
Does the same cross-queue use-after-free happen when a host key is rotated
in configfs and qid 0 runs nvmet_setup_auth() concurrently with an I/O
queue?

Because struct nvmet_sq does not store its own pinned key references,
nvmet_auth_host_hash() and nvmet_auth_ctrl_hash() on qid >=3D 1 pass bare
ctrl->host_key and ctrl->ctrl_key into nvme_auth_transform_key() with no
lock shared with qid 0.  Pinning per-SQ key snapshots under a
controller-level lock would protect both clearing and replacement.

> @@ -252,6 +279,8 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
>  	kfree(sq->dhchap_skey);
>  	sq->dhchap_skey =3D NULL;
>  	sq->dhchap_skey_len =3D 0;
> +	key_put(sq->ctrl->host_key);
> +	key_put(sq->ctrl->ctrl_key);
>  }

[Severity: Critical]
Do these unconditional key_put() calls in nvmet_auth_sq_free() underflow
the key refcount and cause a use-after-free?

nvmet_auth_sq_init() only runs once when a queue is initialized (before
nvmet_setup_auth() even populates ctrl->host_key and ctrl->ctrl_key),
whereas nvmet_auth_sq_free() is called on every NEGOTIATE, on SUCCESS1 or
FAILURE1 in nvmet_execute_auth_receive(), on SUCCESS2 or FAILURE2 in
nvmet_execute_auth_send(), and again in nvmet_auth_sq_destroy().

A single normal bidirectional handshake followed by teardown executes four
unmatched key_put() calls, and a remote peer can send repeated NEGOTIATE
commands to drop the refcount arbitrarily, freeing keys still referenced by
the controller, nvmet_host, and keyring.

[ ... ]

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 34c2e14d0bd92..d865787b096fd 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -41,6 +41,8 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
>  	sq->auth_expiry_active =3D false;
>  	sq->authenticated =3D false;
>  	sq->dhchap_step =3D NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
> +	key_get(sq->ctrl->host_key);
> +	key_get(sq->ctrl->ctrl_key);
>  }

[Severity: Critical]
Does nvmet_auth_sq_init() dereference a NULL sq->ctrl on every queue
creation?

nvmet_sq_init() calls nvmet_auth_sq_init(sq) before Fabrics Connect
attaches sq->ctrl, and even nvmet_sq_create() assigns sq->ctrl only after
nvmet_sq_init() returns.  Likewise, nvmet_sq_destroy() calls
nvmet_auth_sq_destroy() -> nvmet_auth_sq_free() on queues torn down before
Connect while sq->ctrl is still NULL, causing a NULL pointer dereference
whenever a remote peer connects with CONFIG_NVME_TARGET_AUTH enabled.

[ ... ]

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index 7d27a462db4a8..927b39e93f1aa 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h
> @@ -28,6 +28,7 @@ static inline int nvme_tls_psk_validate_key(struct key =
*key)
>  #if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
>  u8 nvme_dhchap_psk_hash(struct key *key);
>  int nvme_dhchap_validate_key(struct key *key);
> +struct key *nvme_dhchap_lookup_key(key_serial_t key_id);
>  #else
>  static inline u8 nvme_dhchap_psk_hash(struct key *key)
>  {
> @@ -37,6 +38,10 @@ static inline int nvme_dhchap_validate_key(struct key =
*key)
>  {
>  	return -EKEYREJECTED;
>  }
> +static inline struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
> +{
> +	return ERR_PTR(-ENOKEY);
> +}
>  #endif

[Severity: Medium]
Is the !CONFIG_NVME_KEYRING stub for nvme_keyring_validate() below in this
header missing the inline qualifier?

include/linux/nvme-keyring.h:nvme_keyring_validate() {
static int nvme_keyring_validate(struct key *keyring)
{
	return -EKEYREJECTED;
}
}

Introduced in commit "nvme-keyring: drop nvme_tls_psk_revoked()", this
triggers -Wunused-function (and fails CONFIG_WERROR=3Dy builds) in every
translation unit that includes linux/nvme-keyring.h without calling
nvme_keyring_validate(), such as drivers/nvme/host/sysfs.c, when
CONFIG_NVME_KEYRING=3Dn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D11
