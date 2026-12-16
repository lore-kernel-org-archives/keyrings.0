Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440197;
	b=taG0ZomvJ3wJthLNj2IVX6Oxgy/gCqEcuH/xcH7LgV8GrNn++AsrhU2LUFGzLeCSrAMd
	 d6vOA4xmGdOZIw4jnRRPo4U26ZUyQwrmhoJHQoiClfBZI4p3/7Uo98Jozgs0W4IPPMsLa
	 Iytz0YDUHKNllgT/aSrh1fpCU16+BympKH2Lw/VWPwMuQ/oUj++4m/+jIE1O6BL0rnNH6
	 WxHwhzXeKhP7JXZwd9lnyO1rRIL1Yi4RlRu1OvPyVIrOzgQLskUhMWQ9SNXseLRZMfirS
	 L40h5BQvM5mZoZ0jlMkEbJcNMMakBx8S4GX6HJVFaRLlc+Hvy0xUgRv8o/0nRgmLpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ID/cGMICcAr2iDTl9Pu33PUJAU9BWCU4ESv5hL+QPVc=;
	b=B/LBdfOJ5XUmS7kwqUnvQcfaFGsiW0+N2YQ84vKNlbLGUVsC+0yeHogygeQvSXa7FbZv
	 9bD4I4YNMBbGtj2K0cVMbZA0+fTiGULpaotQIzWsfnfLumZ0rVZSbGM0iWp0+dM7l8Nws
	 T7e9YRk0KpNFhfntPgKhW9yIYIVvHH78G9EmjyGWxYpkth1ZCKNXa3/W+kb+Hv0OAGUz1
	 3+hdcfSu5cPGCIFBTwUfvQbpmP8zF8sb4G92MPIfQz0QgAdYDcd3lZbQiotwL5Cn/rQf8
	 5rg7dS8EARHp0boVJwBc9tdv9pnOLy8FtWJBWyGrJl1LxOKXlsO5TdtijgE7Qzori6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn7RpfPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBBB606A6A5
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn7RpfPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9501E1F01567;
	Wed, 16 Dec 2026 16:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440197;
	bh=ID/cGMICcAr2iDTl9Pu33PUJAU9BWCU4ESv5hL+QPVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tn7RpfPsY4/LZQE89dXBalsBlWeAXNICggOIbzeBwavBFgL9XDMAqbCqE6nWIg//3
	 +t/vM2Q9fd+TwOLGx3ZOeXTjp6YD95hfMI/CNk0/MBPlF+h6WhPzNNTCNB4l0udFxc
	 PkDjysw0Oe5TlA7aDxngpYd9J6iixSSRZeq5I8B5Rg4tzbv/yVRf4mGW9LFcDTY8G9
	 vtG7nZQK5Lbspb9QHMUb7dv/RR9n8g72KZiBgjcdF0VBLKkVjeT/wBC70AmMip4IF6
	 HwcyKxIakYw9xXoQ7kWjPPD88yUmOPNpz5ORrxuRpKDQ8nl1GJs+I4PADP9KJ1iZLj
	 9McpzkZ5H1xNQ==
Message-ID: <sashiko-outbox-273540@kernel.org>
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
In-Reply-To: <20261216-dhchap-keyring-v4-v10-9-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-9-2aa8028e00fa@kernel.org>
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
Date: Wed, 16 Dec 2026 16:56:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme: NULL dereference in nvme_auth_transform_key() on revoked
  key
- [Medium] nvme: unused nvme_keyring_validate() warning in sysfs.c
  without NVME_KEYRING
- [Medium] nvme: removing nvme_auth_stop() allows mid-handshake
  DH-HMAC-CHAP key swaps
- [Low] nvme: sysfs-nvme omits invalid-key error returns for
  dhchap_secret
--

commit ff60a921405050dfcd094f75e8b1436691206427
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into 'dhchap' keyring entries
during fabrics option parsing and stores key references in
nvmf_ctrl_options instead of plain secret strings.  It also adds the
kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the
active key serials.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..2602a4e32f9b9 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -183,6 +183,25 @@ Description:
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
> +
> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
> +		for fabrics controllers.
> +

[Severity: Low]
Should the adjacent dhchap_secret and dhchap_ctrl_secret documentation also
be updated to note that reads now return negative error codes when the
backing key is invalid?

dhchap_secret_show() and dhchap_ctrl_secret_show() now call
nvme_dhchap_validate_key() and return errors such as -ENOKEY, -EKEYREVOKED,
-EKEYEXPIRED, or -EKEYREJECTED instead of always returning a string.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 281f8e72b21c4..d1f57f715be0a 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -6,6 +6,8 @@
>   */
> =20
>  #include <linux/nvme-auth.h>
> +#include <linux/nvme-keyring.h>
> +#include <linux/key-type.h>
>  #include <linux/blkdev.h>
> =20
>  #include "nvme.h"

[Severity: Medium]
Does this unconditional include break builds with CONFIG_NVME_CORE enabled
and CONFIG_NVME_KEYRING disabled?

When CONFIG_NVME_KEYRING is disabled, include/linux/nvme-keyring.h defines
the fallback stub for nvme_keyring_validate() as static without inline.
Since sysfs.c is built unconditionally for nvme-core and never calls
nvme_keyring_validate(), compiling with CONFIG_NVME_KEYRING=3Dn triggers
-Wunused-function and fails under CONFIG_WERROR=3Dy.  Adding inline to the
stub in include/linux/nvme-keyring.h would fix this.

[ ... ]

> @@ -818,55 +820,74 @@ static ssize_t dhchap_secret_show(struct device *de=
v,
[ ... ]
>  static ssize_t dhchap_secret_store(struct device *dev,
>  		struct device_attribute *attr, const char *buf, size_t count)
[ ... ]
> -	nvme_auth_stop(ctrl);
[ ... ]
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

[Severity: Medium]
Can removing nvme_auth_stop(ctrl) here and in dhchap_ctrl_secret_store()
allow ctrl->host_key or ctrl->ctrl_key to be swapped mid-handshake?

nvme_queue_auth_work() releases ctrl->dhchap_auth_mutex across the fabric
Reply/Success1 round-trip.  If a concurrent re-authentication is running
(for example from NVME_SC_AUTH_REQUIRED in nvme_complete_rq()), writing
dhchap_ctrl_secret can replace ctrl->ctrl_key in between:

CPU0 (nvme_queue_auth_work)           CPU1 (dhchap_ctrl_secret_store)
mutex_lock(&ctrl->dhchap_auth_mutex)
  nvme_auth_dhchap_setup_host_response()
mutex_unlock(&ctrl->dhchap_auth_mutex)
send Reply / wait for Success1
                                      mutex_lock(&ctrl->dhchap_auth_mutex)
                                        ctrl->ctrl_key =3D new_key
                                      mutex_unlock(&ctrl->dhchap_auth_mutex)
receive Success1 (signed w/ old key)
mutex_lock(&ctrl->dhchap_auth_mutex)
  nvme_auth_dhchap_setup_ctrl_response()
    <-- uses new_key, fails verification
mutex_unlock(&ctrl->dhchap_auth_mutex)

This causes crypto_memneq() in nvme_auth_process_dhchap_success1() to fail
and send FAILURE2 to the target.  Similarly, replacing ctrl->host_key while
nvme_ctrl_auth_work() iterates over queues can authenticate different queues
in the same pass with different keys.  Keeping nvme_auth_stop(ctrl) before
updating the key avoids the race.

[ ... ]

> @@ -877,62 +898,125 @@ static ssize_t dhchap_ctrl_secret_show(struct devi=
ce *dev,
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

[Severity: High]
Can revoking a dhchap key whose serial is exposed here or via
kxchap_ctrl_key cause a NULL pointer dereference in
nvme_auth_transform_key()?

This patch validates keys with nvme_dhchap_validate_key() in sysfs and
nvme_auth_init_ctrl(), but nvme_auth_transform_key() still checks only
key_is_negative(key):

drivers/nvme/common/auth.c:nvme_auth_transform_key() {
	down_read(&key->sem);
	if (key_is_negative(key)) {
		pr_warn("%s: key %08x invalid\n",
			__func__, key_serial(key));
		up_read(&key->sem);
		return -ENOKEY;
	}
	key_len =3D user_read(key, NULL, 0);
}

When key_revoke() revokes a dhchap key, key->state remains positive while
user_revoke() clears key->payload to NULL.  On the next DH-HMAC-CHAP
authentication, key_is_negative(key) returns false and user_read()
dereferences upayload->datalen on a NULL payload.

Because key_is_negative(key) also ignores KEY_FLAG_INVALIDATED and key
expiry, invalidated or expired keys continue to be accepted during
authentication.  Calling nvme_dhchap_validate_key(key) under
down_read(&key->sem) in nvme_auth_transform_key() would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D9
