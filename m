Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424263;
	b=swEapIs9rYDo6p417/CwK3LfDeGntX8AE3119J+ucx3CR8rByafrz/BP324wCfIsGN3N
	 Gvx3/gV++P1B21H88AL5XsAdf4xI9rYQajRlfm4MG3Bruz0zN+z2LW3XyX6A2/d2G5hnj
	 kYjWV0uNNxxixsv4lFm4e1LGk1uEKhDtGFFnrV16EiBXhJJ/W/b231k08yr49ejpRrjEj
	 VXAGfH7Pt6T1eeojc2wDsP3YBibb0odJIgZ8wwrjfAWGtCzEJfVWdE6Kbfh25ZNN/Xmg0
	 XGA5TedkfaMewY7baFclx5H0r9veeWNDJjt4hYvQ7LqB3URK8B282zOmb6ZhZKFTiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1XvL8LgXL0OaXoUZ83Ng6MQNJmwcKFbaJusTfsEXrY=;
	b=maUvI8KvZBmzWCwl88QYYJsDLCml3i8VzSAx+TDAIw9Py/JU2ijUnYqYYt0nN8O2tcAG
	 c9wGb+u2bv9tzlcq0Bn57Shf/8MtRrSQ8w1F4PJBEAwC0Mqoefzqkb9UMSYLziMhteCM+
	 p6osTE2AuLEVzNxfNK2E0CG+NXooyKCFRaOr1Q/6p42LOhRKoDTsCWfCLhvaiAXyOCd/S
	 7lHcYOj50jGYRP/SAJV9LitoahCc6QuhLM1ECw5QPvsN/uBd1CPO8BdujRRMH1MM+y0Jf
	 hmMxxnFhvJvv+SwKvHi97VVWc/3YBs9ak2WUSfXro2sGTwQVraky4tElUT+AFKykqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEo86d6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314A9606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEo86d6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72D41F00936;
	Wed, 16 Dec 2026 12:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424262;
	bh=w1XvL8LgXL0OaXoUZ83Ng6MQNJmwcKFbaJusTfsEXrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kEo86d6z+W8eR9gfhuetSIT5lQCjFx+mj7hlcmnUXAQCimnM4BwoRro9k+N44IZTc
	 AeOi/dQ5m6msDKggaDv4mEZ1Vsyk2ZTjravqZlDxPYwiVtEW8qfrGDg8rbvgAP7mPQ
	 3eCV+kkntKentJ9q2t0m1GfZMl643vgHC/Ur6JgsoJ9CWzoReW9Ki20klvo9xL5k9e
	 vn2VVrcj4sIv3BlXw4tuQRW2EqCQ2NIRWvCRA02p6MDCnxFVAst0BH5PTUNWjqXosf
	 NtPapfAOPfCgQH13VFesOTcl9bY6LCKykNfpWhWJHBJsyhB0yjTW2xvGKSgfyUdenO
	 h1aLJZXw/iu4Q==
Message-ID: <sashiko-outbox-273015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/11] nvme-auth: distinguish between generated and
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
In-Reply-To: <20261216-dhchap-keyring-v4-v9-11-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-11-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:31:01 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] nvme-fabrics: kxchap key options missing from NVMF_ALLOWED_OPTS
- [High] nvme-auth: NULL ctrl->opts deref in nvme_auth_clear_key()
- [High] nvme-fabrics: wrong keyring validation and uninit ret in
  keytype_psk
- [High] nvmet-auth: cross-queue UAF on ctrl keys in nvmet_setup_auth()
- [Medium] nvme-auth: hex output vs base-0 parsing mismatch in kxchap
  sysfs handlers
- [Medium] nvme-auth: leak of dhchap_secret buffer on -EPERM in sysfs
  store handlers
- [Medium] nvmet-auth: key invalidation breaks active auth,
  contradicting commit log
- [Medium] nvmet: format %ld mismatch for 32-bit key_serial_t in
  configfs show
- [Medium] nvme-fabrics: unguarded nvme_dhchap_lookup_key() call in
  nvmf_parse_options()
- [Medium] nvme: dhchap_secret_show() emits undocumented bare hex key
  serials
- [Low] nvme-auth: nvme_auth_init_ctrl() discards ctrl_key validation
  error
- [Low] nvme: ABI docs and commit message omit pre-provisioned key
  serial format
--

commit bf1d5d402797fd49f3b7df31a0587b9178d1b19c
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: distinguish between generated and pre-provisioned keys

This commit tracks whether DH-HMAC-CHAP keys were auto-generated or
pre-provisioned so only generated keys are invalidated on replacement or
teardown, and adds kxchap_host_key and kxchap_ctrl_key connect options
and writable sysfs attributes for rotating pre-provisioned keys.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 764c181ba2c67..fa09d249400da 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -191,12 +191,16 @@ Contact:	Hannes Reinecke <hare@suse.de>
>  Description:
>  		kxchap_host_key: Shows the key serial of the key containing
>  		the DH-HMAC-CHAP secret for this controller.
> -		Reading returns "none" if not set or an error code
> -		if the key is invalidated.
> +		Reading returns an empty string if not set or an error
> +		if the key is invalid. Writing the key serial of
> +		a pre-provisioned key triggers re-authentication with
> +		the current key contents; this allows to rotate a
> +		pre-provisioned key by updating the key contents.
> +		Writing is not permitted for generated keys.
> =20
>  		kxchap_ctrl_key: Shows the key serial of the key containing
>  		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> -		Same format as dhchap_key.
> +		Same format as kxchap_host_key.

[Severity: Low]
Should the ABI documentation and commit message also cover the new key
serial format across all affected attributes?

This entry does not specify the key serial format for kxchap_host_key and
kxchap_ctrl_key, and the adjacent dhchap_secret / dhchap_ctrl_secret entry
in Documentation/ABI/stable/sysfs-nvme is not updated for returning a hex
key serial on read or -EPERM on write for pre-provisioned keys.  Similarly,
Documentation/ABI/stable/configfs-nvmet still states that dhchap_key and
dhchap_ctrl_key accept a "DHHC-1:" string, without documenting numeric key
serials on write or serial read-back, and the commit message omits these
user-visible read-back changes.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 4ade36dbfacc5..bc8ec4a5f6de8 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1027,15 +1027,30 @@ static void nvme_ctrl_auth_work(struct work_struc=
t *work)
>  static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
>  {
>  	struct key *key;
> +	key_serial_t key_id;
> +	bool generated;
> =20
>  	if (is_ctrl) {
> +		key_id =3D key_serial(ctrl->opts->dhchap_ctrl_key);
>  		key =3D ctrl->ctrl_key;
>  		ctrl->ctrl_key =3D NULL;
> +		generated =3D ctrl->ctrl_key_generated;
> +		ctrl->ctrl_key_generated =3D false;
>  	} else {
> +		key_id =3D key_serial(ctrl->opts->dhchap_key);
>  		key =3D ctrl->host_key;
>  		ctrl->host_key =3D NULL;
> +		generated =3D ctrl->host_key_generated;
> +		ctrl->host_key_generated =3D false;
>  	}

[Severity: High]
Can this dereference a NULL ctrl->opts on non-fabrics controllers?

nvme_free_ctrl() unconditionally calls nvme_auth_free() ->
nvme_auth_clear_host_key() and nvme_auth_clear_ctrl_key() for every
controller.  On PCIe controllers ctrl->opts is NULL (as guarded in
nvme_auth_init_ctrl()), so freeing a PCIe controller with
CONFIG_NVME_HOST_AUTH enabled triggers an immediate NULL pointer
dereference.

[ ... ]

> @@ -1085,6 +1102,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  				key_serial(ctrl->opts->dhchap_ctrl_key));
>  			return -EKEYREVOKED;
>  		}
> +		ctrl_key_generated =3D ctrl->opts->dhchap_ctrl_key_generated;
>  	}

[Severity: Low]
Should the error path just above return ret instead of -EKEYREVOKED?

Commit "nvme: parse dhchap keys during option parsing" discarded ret from
nvme_dhchap_validate_key(ctrl_key), masking other validation errors such as
-EKEYEXPIRED or -EKEYREJECTED, unlike the host_key check right above it.

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 5ea9079cf4361..f3007341f7a1f 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -716,6 +716,8 @@ static const match_table_t opt_tokens =3D {
>  #ifdef CONFIG_NVME_HOST_AUTH
>  	{ NVMF_OPT_DHCHAP_SECRET,	"dhchap_secret=3D%s"	},
>  	{ NVMF_OPT_DHCHAP_CTRL_SECRET,	"dhchap_ctrl_secret=3D%s"	},
> +	{ NVMF_OPT_KXCHAP_HOST_KEY,	"kxchap_host_key=3D%d"	},
> +	{ NVMF_OPT_KXCHAP_CTRL_KEY,	"kxchap_ctrl_key=3D%d"	},
>  #endif

[Severity: High]
Are NVMF_OPT_KXCHAP_HOST_KEY and NVMF_OPT_KXCHAP_CTRL_KEY missing from
NVMF_ALLOWED_OPTS?

nvmf_create_ctrl() validates opts->mask against NVMF_ALLOWED_OPTS |
ops->allowed_opts | ops->required_opts, and neither NVMF_ALLOWED_OPTS nor
any fabrics transport driver includes these two bits.  Every connect using
kxchap_host_key=3D or kxchap_ctrl_key=3D is therefore rejected with -EINVAL.

[ ... ]

> @@ -1097,30 +1116,70 @@ static int nvmf_parse_options(struct nvmf_ctrl_op=
tions *opts,
>  		goto out;
>  	}
> =20
> -	if (host_secret) {
> +	if (kxchap_host_key_id > 0) {
> +		if (host_secret) {
> +			pr_warn("cannot specify both 'dhchap_secret' and 'kxchap_host_key'\n"=
);
> +			ret =3D -EINVAL;
> +			goto out;
> +		}
> +		key =3D nvme_dhchap_lookup_key(kxchap_host_key_id);

[Severity: Medium]
Can these unguarded calls to nvme_dhchap_lookup_key() (here and for
kxchap_ctrl_key_id below) cause a vmlinux link failure when
CONFIG_NVME_FABRICS=3Dy, CONFIG_NVME_HOST_AUTH=3Dn, CONFIG_NVME_TARGET=3Dm,=
 and
CONFIG_NVME_TARGET_AUTH=3Dy?

Because the NVMF_OPT_KXCHAP_* switch cases pass the key IDs to external
match_int(), the compiler cannot eliminate the nvme_dhchap_lookup_key()
calls when CONFIG_NVME_HOST_AUTH=3Dn.  In that configuration
CONFIG_NVME_KEYTYPE_DHCHAP is selected as m, so IS_ENABLED() in
include/linux/nvme-keyring.h exposes the extern prototype to built-in
fabrics.o while the symbol lives in nvme-keytype-dhchap.ko.  Guarding the
switch cases and lookup blocks with #ifdef CONFIG_NVME_HOST_AUTH (matching
opt_tokens and nvme_dhchap_psk_create()) avoids the link error.

[Severity: High]
Also in nvmf_parse_options(), does NVMF_OPT_KEYRING break custom TLS
keyrings after commits "nvme-keyring: drop nvme_tls_psk_revoked()" and
"nvme-common: Separate out keytype 'psk'"?

NVMF_OPT_KEYRING calls nvmf_parse_key(), which validates the key via
nvme_tls_psk_validate_key():

drivers/nvme/common/keytype_psk.c:nvme_tls_psk_validate_key() {
	int ret;

	if (IS_ERR_OR_NULL(key))
		return -ENOKEY;
	down_read(&key->sem);
	if (key_is_negative(key))
		ret =3D -EKEYEXPIRED;
	if (!ret)
		ret =3D key_validate(key);
	if (!ret && key->type !=3D &nvme_tls_psk_key_type)
		ret =3D -EKEYREJECTED;
	...
}

ret is uninitialized when !key_is_negative(key), so every normal positive
key reads garbage from the stack and can either fail spuriously or skip
key_validate() and type checking.  When ret happens to be 0,
key->type !=3D &nvme_tls_psk_key_type rejects every genuine keyring with
-EKEYREJECTED while accepting a psk key as opts->keyring.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 15abc7fcecf9d..062c26fee5f76 100644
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

[Severity: Medium]
As reported by Martin Belanger on v7 [1], should dhchap_secret_show() (and
dhchap_ctrl_secret_show()) emit a bare hex key serial for pre-provisioned
keys?

Userspace such as libnvme reads dhchap_secret and passes the value back to
dhchap_secret=3D on reconnect, which calls nvme_dhchap_psk_preparse() and
rejects anything without the "DHHC-1:" prefix with -EINVAL; bare %08x hex
is also rejected or misparsed by base-0 kxchap_host_key=3D.  The host alrea=
dy
exposes dedicated kxchap_host_key and kxchap_ctrl_key attributes for key
serials.

[ ... ]

> @@ -868,6 +873,15 @@ static ssize_t dhchap_secret_store(struct device *de=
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
> +		return -EPERM;
> +	}

[Severity: Medium]
Does this -EPERM return leak dhchap_secret without calling
kfree_sensitive(dhchap_secret)?

The same leak happens in dhchap_ctrl_secret_store() when
!ctrl->ctrl_key_generated, leaving the unzeroed plaintext secret buffer in
kernel heap memory on every rejected write.

[ ... ]

> @@ -994,7 +1023,55 @@ static ssize_t kxchap_host_key_show(struct device *=
dev,
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
>  	return ret < 0 ? ret : count;
>  }
> -static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> +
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

[Severity: Medium]
Does the format mismatch between kxchap_host_key_show() and
kxchap_host_key_store() break read-and-write round-tripping for most key
serials?

kxchap_host_key_show() emits unprefixed zero-padded hex ("%08x\n"), while
kstrtos32(buf, 0, &key_id) uses base 0, which treats a leading 0 as octal
and rejects hex digits a-f with -EINVAL (or parses a different value and
fails with -EBUSY).  The same mismatch occurs in kxchap_ctrl_key_show() and
kxchap_ctrl_key_store().

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6339ac3731ced..64f65b951cc18 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -40,10 +47,20 @@ static void nvmet_auth_update_key(struct nvmet_host *=
host, bool set_ctrl,
>  	if (old_key) {
> -		pr_debug("%s: invalidated %s key %08x\n", __func__,
> -			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
> -		key_invalidate(old_key);
> +		/*
> +		 * Generated keys are private to this host and can be
> +		 * invalidated; pre-provisioned keys must not be modified,
> +		 * we just drop our reference.
> +		 */
> +		if (old_generated) {
> +			pr_debug("%s: invalidate %s key %08x\n", __func__,
> +				 set_ctrl ? "ctrl" : "host",
> +				 key_serial(old_key));
> +			key_invalidate(old_key);
> +		}
>  		key_put(old_key);
>  	}
>  }

[Severity: Medium]
Does calling key_invalidate(old_key) here abort currently running
authentications, contradicting the commit message?

nvmet_setup_auth() only takes a reference via key_get() without caching the
payload, and nvmet_auth_host_hash() (REPLY) and nvmet_auth_ctrl_hash()
(SUCCESS1) later call nvme_auth_transform_key(), which calls
key_validate(key) and returns -ENOKEY once KEY_FLAG_INVALIDATED is set.
Replacing a generated key in configfs therefore fails any in-progress
authentication and subsequent I/O queue authentications on active
controllers.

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
Can dropping ctrl->host_key and ctrl->ctrl_key here cause a cross-queue
use-after-free while an I/O queue is authenticating?

CPU0 (admin queue, sq0)           CPU1 (I/O queue, sqN)
nvmet_execute_auth_send()         nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)       mutex_lock(&sqN->auth_lock)
  nvmet_setup_auth(...)             nvmet_auth_reply()
    down_read(&nvmet_config_sem)      nvmet_auth_host_hash()
    key_put(ctrl->host_key)             nvme_auth_transform_key(...)
    ctrl->host_key =3D NULL                 down_read(&key->sem)
    (key GC frees struct key)               <-- use-after-free

sq0 and sqN only hold their own per-SQ auth_lock, and nvmet_auth_host_hash()
passes bare ctrl->host_key without taking a reference or a shared
controller lock.  Once an admin clears host->dhchap_key in configfs so ctrl
holds the final reference, a remote peer sending AUTH_SEND NEGOTIATE on sq0
concurrently with AUTH_SEND REPLY on sqN can trigger a use-after-free on
key->sem; the same race applies to ctrl->ctrl_key in nvmet_auth_ctrl_hash()
and to the key replacement path later in nvmet_setup_auth().

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index 01a7e3bc87881..4c9fecb8082d4 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct =
config_item *item,
>  	down_read(&key->sem);
>  	ret =3D nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		ret =3D key->type->read(key, page, PAGE_SIZE);
> -		if (ret > 0) {
> -			page[ret] =3D '\n';
> -			ret++;
> -		}
> +		if (host->dhchap_key_generated) {
> +			ret =3D key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] =3D '\n';
> +				ret++;
> +			}
> +		} else
> +			ret =3D scnprintf(page, PAGE_SIZE,
> +					"%ld\n", key_serial(key));
>  	}

[Severity: Medium]
Should "%ld\n" be "%d\n" here and in nvmet_host_dhchap_ctrl_key_show()?

key_serial_t is a 32-bit int32_t, so passing key_serial(key) to "%ld\n"
triggers a -Wformat warning (breaking 64-bit builds with CONFIG_WERROR=3Dy)
and undefined behavior at runtime.  Note also that emitting decimal on
target configfs while emitting unprefixed hex on host sysfs is inconsistent
across host and target.

[1] https://lore.kernel.org/r/17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D11
