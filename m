Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734179;
	b=ir3UbnpJmN2CUoelTllW/+5y7IquckfQ0nBrb0YEZ3zvRGC1ec/fU6q9CvshbSuVPKGf
	 2wbj4326bq8ZyoKMGNyGCIZL3fbFrSJOKyxBf1v6mPLmJ02Noz2n9rNn+Nz29dIQuVlEi
	 4+F6Bewy0UR2AfaLA35M2GFZI/uKKNU4vBrK6iHwuF5+6dva6ygP6eMdgpuCWJPXEQMTG
	 T4QWX2Z2ObMmn9RegZmRlBk61mZi3IjHyrp+ENGRBx7GW05rA53m2CEn8Dia1RolArm92
	 tbTjZkdKmvWdfRcqmapXuzcwhJBH92REDfSBbwWyoixJxLWWcP7OzlCsFnhs1zhzrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9JiVjNqpKZTyUhUHVy6BvmYWQx4RqLVywvCCHsgoIc=;
	b=lO/Y/hk4FBwSMXwKXL/0Y4bW4L1kH5cy30LauWfi1iKa1nPPk/1TIHrCuaiyJnsj2LxY
	 6PhqVy0ZB/Hpos+JaQY7ZkstPaoYZpBXzzUktWY+EIW7CTUDLwxdvlUJpltj9nQu66mR3
	 I68HR/wB4ltUA/tIRchoNiyMH+VechH0jAfbNjmFKe8G/s70fBS6v9sAlkLiAVqkgJR0E
	 1nDF6+cyNwke5jNRQ86tgTcHY8XXzHRK6d5e3Fwy962aq3sjELW5+sAyqCCFg6NbWV+z9
	 FS8/o1z3h1oRSPTKFcEXohCsKcdwVcHxsTObfdrSpFNKvfgobBJM3KpS8SxmjAuNN3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq4pXl2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BE7606A686
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq4pXl2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582A51F0092B;
	Tue,  8 Dec 2026 12:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734179;
	bh=Q9JiVjNqpKZTyUhUHVy6BvmYWQx4RqLVywvCCHsgoIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hq4pXl2bJ6+KrtRD5WlVyTUsdE616kcf9zTmO32Mj1HwOXq4w/PSbp82+uiEVuW76
	 T/eAOeSsF63VGLgvNWZfO2BkWTPxAxNObD33xO5CryH0JSAaL2EaNL54giKrsoKOtT
	 yv/+Ipw6/KNZrRlZljSYrhl7dBHoi3tvpPLDzK/psfRfFNSVDNyImcxPPhaNqXl+Lz
	 uUGAgFxLRW4p7fVPqeFZ4QF95WIiK/7hUpAjWP6ZGGif3TtBwmcJ1OaM0IXv1IVg28
	 hkUtlzwAYJ5ZBjvVufaPLfI+ZNBoUGFm+DYA3ZrVLUKxYSoXzA0xclWEuCJZ09wCuz
	 MB+n4xZ+dqACg==
Message-ID: <sashiko-outbox-256526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/15] nvme-auth: allow to specify the key by key
 serial
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:49:37 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] nvmet-auth: unbalanced up_read() and unlocked key read in
  configfs show
- [High] nvme-auth: uninstantiated or negative key serial causes NULL
  dereference
- [High] nvmet-auth: ERR_PTR dereference via key_serial() in
  nvmet_auth_update_key()
- [Medium] nvme-auth: key reference leak on validation failure in
  nvme_auth_extract_key()
- [Medium] nvme-auth: key_lookup() in nvme_auth_extract_key() skips
  state and LSM checks
--

commit 6bb712b57ecb9fd81acdb8659346dfbc53abd37e
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: allow to specify the key by key serial

This commit updates nvme_auth_extract_key() to check whether the input
string is a positive key serial number and look up that key via
key_lookup() before falling back to key description lookup or key
generation.

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 15e72fe8868af..1760182e1d120 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c

[ ... ]

> @@ -158,7 +158,18 @@ struct key *nvme_auth_extract_key(const char *input,=
 size_t input_len,
>  				  bool *generated)
>  {
>  	struct key *key;
> -
> +	key_serial_t key_serial;
> +
> +	/* Check if @input is a key serial */
> +	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
> +		key =3D key_lookup(key_serial);
> +		if (!IS_ERR(key)) {
> +			if (!nvme_dhchap_validate_key(key)) {
> +				*generated =3D false;
> +				return key;
> +			}
> +		}
> +	}
>  	/* Check if @input is a key description */
>  	key =3D nvme_dhchap_psk_lookup(input);
>  	if (!IS_ERR(key)) {

[Severity: Medium]
Does this leak the key reference when nvme_dhchap_validate_key() fails?

key_lookup() increments key->usage, and nvme_dhchap_validate_key() does not
release it.  If a non-dhchap key serial or a revoked key is passed, executi=
on
falls through and overwrites key without calling key_put(key), permanently
pinning the key and its quota.

Falling through to nvme_dhchap_psk_create() also masks the validation error
(such as -EKEYREVOKED or -EKEYEXPIRED) behind -EINVAL.

[Severity: High]
Can key_lookup() return an uninstantiated or negatively instantiated dhchap
key here and cause a NULL pointer dereference during authentication?

nvme_dhchap_validate_key() only calls key_validate() and checks key->type,
neither of which checks key_is_positive(key).  If a request_key("dhchap", .=
..)
upcall fails, key_reject_and_link() leaves a negative key in key_serial_tree
with a future expiry and a NULL payload, which passes validation.

When authentication later runs nvme_auth_transform_key(), user_read()
dereferences upayload->datalen on that NULL payload.  Checking
key_is_positive(key) in nvme_dhchap_validate_key() would reject these keys
and provide the acquire barrier pairing with mark_key_instantiated().

[Severity: Medium]
Should the key_lookup() path also enforce LSM permission checks in addition
to verifying positive key instantiation?

Unlike nvme_dhchap_psk_lookup(), which goes through keyring_search() and
key_task_permission(), raw key_lookup() bypasses security_key_permission()
and does not wait for or verify positive instantiation (allowing a negative
dhchap key to crash user_read() in nvme_auth_transform_key()).

Because the .nvme keyring is not linked into process keyrings,
lookup_user_key() is not a drop-in replacement; checking key_is_positive(ke=
y)
and calling security_key_permission() or key_task_permission() with
KEY_NEED_SEARCH would match the existing description lookup path.

[Severity: High]
In nvmet_auth_update_key(), introduced earlier in this series by commit
"nvmet-auth: parse dhchap key from configfs attribute", does the IS_ERR(key)
path dereference an ERR_PTR via key_serial()?

drivers/nvme/target/auth.c:nvmet_auth_update_key() {
    ...
	key =3D key_lookup(old_key_id);
	if (IS_ERR(key)) {
		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
			set_ctrl ? "ctrl" : "host", key_serial(key));
		return PTR_ERR(key);
	}
    ...
}

key_serial() only guards against NULL, so passing ERR_PTR(-ENOKEY) when the
old key has been reclaimed before updating or clearing the host key causes a
kernel oops.  This should log old_key_id instead.

[Severity: Critical]
In nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show(),
introduced earlier in this series by commit "nvmet-auth: parse dhchap key
from configfs attribute", does reading either attribute call
key->type->read() unlocked and perform an unbalanced up_read(&key->sem)?

drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
    ...
		if (nvme_dhchap_validate_key(key))
			ret =3D sprintf(page, "<invalid>\n");
		else if (host->dhchap_key_generated) {
			ret =3D key->type->read(key, page, PAGE_SIZE);
			if (ret > 0) {
				page[ret] =3D '\n';
				ret++;
			}
		} else
			ret =3D scnprintf(page, PAGE_SIZE,
					"%s\n", key->description);
		up_read(&key->sem);
		key_put(key);
    ...
}

nvme_dhchap_validate_key() releases key->sem before returning, and neither
show function calls down_read(&key->sem).  Because CONFIGFS_ATTR() makes
these attributes world-readable, any unprivileged local user reading them
corrupts key->sem via the unbalanced up_read().

When the key was generated, key->type->read() also calls
user_key_payload_locked(key) without holding key->sem, racing with
user_update() or user_revoke() and risking a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D11
