Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734349;
	b=JyvfJ5JAlRGIwq+JF94Un5GpQ32WAmNOvPxmUpW3DwiFNDJeNRtbEAi/7dhYb6abezO4
	 FAMVxWn3Uw4f7Lm+6Ygug408cy0NylGpQ9IeuiriAATGqeuLf2VFSk0NYQexLwlp/7qDt
	 j82QLVDhcS6N2mogtfm8rg8U0CFULWSNIGJ3jgUkRobMPaxP1sJ/I8qaX62hTVpN58pe0
	 2QxHoDqGMKjYEQCx0ffsv8uqpSxIDlY6iSgZZhdNQiik3zIu62YVPkaB2V8TSo6jM//tv
	 84CFpg/d9kiozfxcbrC0sItmW22M7RZVMwti9/5FAml7iK9TA6iESrgiYIR1gUqBcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IuGckYbyJN5V1CytIexMjoKi1sN55vlAfNa4Fjdan1I=;
	b=PVX8uB4htmPVuq1rBtCmnPu14OWDi8PiIBAvH2JIy3+ef0XKv/CyXjQCIwlBgRQembZ5
	 R433s8ER2kt1PYYUoISUgbEgHbt5whm9PchlL+GhXAcV5EKC84Vrtx8jyzdM7uyt2lHZS
	 yluCZtPCxp1ns+6yzjukqKUj4a53AwjD5jdtzQ+xkhkvQ0zkldKLTfgmztA2L1EgAy4xa
	 RuK1kM8x9vmsZzmwcADN5JVP3Y6SDehB+Ghu85Z/DWIOC6afpQbElLaDBK5lLwR3eqfvv
	 cLgvyQ2zqqvDau2mbAdWLu+cHTpLeakAInl1ih6+WzCZZxf+FNAiMcALpTP+xM5jf9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfppvUxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C493606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfppvUxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743571F0092B;
	Tue,  8 Dec 2026 12:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734349;
	bh=IuGckYbyJN5V1CytIexMjoKi1sN55vlAfNa4Fjdan1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfppvUxbzSFUqHaWE/WLR52K9yEhEOnK9QWfkQj++EWb8vsCBG6zMnh6Z1elRkOlD
	 OsrsR9nxNct3JIMsYq+MVS+ce/SqyVa2Kw7hPrbkwIcY+b/Wl8mC8wCKczR5iX04pJ
	 JuKkIGQHKEzr0JPBMohQ6793VKNlRG6k/MaiHyMTxN1a3iAJwxLHJWmC8CkDvHwDoc
	 t8CsFRyodGqUjfHhoL48sLntyxqP3Y/qLm5kAoO6HIqnpuj40rvZ2G3P56ErFrgx+A
	 F+0yV+4pR1Vm0L8bdbO9SGF1J/9Qe16G5554Ei5zn6g97OwNOLQ+GpdR+PGg7TFqIT
	 VnFouJKit4eXg==
Message-ID: <sashiko-outbox-256533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/15] nvme-auth: allow to update pre-provisioned
 keys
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
In-Reply-To: <20261208-dhchap-keyring-v4-v8-14-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-14-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:52:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nvme-auth: key reference leak in nvme_auth_extract_key() on
  validation failure
- [Medium] nvme-auth: dhchap_*_secret_store() revokes active key when
  old_key =3D=3D key
- [Low] nvme-auth: commit message falsely claims to add dhchap key_type
  .update
- [Low] nvme-auth: dhchap_ctrl_secret_store() logs host key on
  out_revoke path
--

commit 88d99c27c3a8d0801e721b3392a34ea8a4d1fa3a
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: allow to update pre-provisioned keys

This commit updates dhchap_secret_store() and dhchap_ctrl_secret_store()
to reject replacing pre-populated keys via sysfs and to avoid revoking
keys still referenced by fabric options.

> In order for this to work we need to disallow changing of
> pre-provisioned keys from sysfs, and implement an .update callback
> to the dhchap key type.

[Severity: Low]
Is the commit message accurate about implementing an .update callback?
This patch only modifies drivers/nvme/host/sysfs.c; .update =3D user_update
was already added to nvme_dhchap_psk_key_type in commit "nvme-keyring:
add 'dhchap' key type".

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 47e36e1f37c6e..d27bcc75392a2 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

> @@ -873,16 +874,41 @@ static ssize_t dhchap_secret_store(struct device *d=
ev,
>  	}

[Severity: Medium]
Does nvme_auth_extract_key() leak a struct key reference when a numeric
key serial fails validation?

In commit "nvme-auth: allow to specify the key by key serial",
nvme_auth_extract_key() acquires a reference with key_lookup(), but
overwrites key without calling key_put() if nvme_dhchap_validate_key()
returns non-zero:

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

Writing a positive serial for any non-dhchap or revoked key to
dhchap_secret or dhchap_ctrl_secret permanently pins that struct key and
its payload in memory.

>  	mutex_lock(&ctrl->dhchap_auth_mutex);
>  	old_key =3D ctrl->host_key;
> -	if (old_key && key_serial(old_key) =3D=3D key_serial(key)) {
> -		dev_warn(ctrl->device, "using existing key %08x\n",
> -			 key_serial(old_key));
> -		old_key =3D key;
> -	} else {
> -		if (ctrl->host_key_generated) {
> -			dev_dbg(ctrl->device, "revoke host key %08x\n",
> -				key_serial(old_key));
> -			key_revoke(old_key);
> +	if (old_key) {
> +		/*
> +		 * Pre-populated keys cannot be changed; key rotation
> +		 * has to be done via 'keyctl update'.
> +		 */
> +		if (!ctrl->host_key_generated) {
> +			if (key_serial(old_key) !=3D key_serial(key)) {
> +				dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
> +					 key_serial(old_key));
> +				mutex_unlock(&ctrl->dhchap_auth_mutex);
> +				ret =3D -EPERM;
> +				goto out_revoke;
> +			}
> +			old_key =3D key;
> +		} else {
> +			/*
> +			 * And only revoke the key if it's not the configured
> +			 * key, otherwise it might be used by other controller
> +			 * instances (and will be revoked when freeing fabric
> +			 * options anyway).
> +			 */
> +			if (key_serial(old_key) !=3D ctrl->opts->dhchap_key) {
> +				dev_dbg(ctrl->device, "revoke host key %08x\n",
> +					key_serial(old_key));
> +				key_revoke(old_key);
> +			}
> +		}
> +		if (old_key =3D=3D key) {
> +			dev_warn(ctrl->device, "using existing key %08x\n",
> +				 key_serial(old_key));
> +			old_key =3D key;
> +			key =3D NULL;
>  		}
> +	}

[Severity: Medium]
Can this revoke the active ctrl->host_key while keeping it installed?

Suppose a controller connects with a raw secret (creating K1 in
ctrl->opts->dhchap_key), rotates once via sysfs with a second raw secret
(creating generated key K2 in ctrl->host_key), and then K2's serial or
description is written back to dhchap_secret to re-authenticate.
nvme_auth_extract_key() returns key =3D=3D old_key (K2), ctrl->host_key_gen=
erated
is true, and key_serial(old_key) !=3D ctrl->opts->dhchap_key, so
key_revoke(old_key) runs before the old_key =3D=3D key check.

The immediately queued dhchap_auth_work (nvme_auth_transform_key() ->
key_validate()) then fails with -EKEYREVOKED, and dhchap_ctrl_secret_store()
has the same ordering issue.  Checking old_key =3D=3D key before the revoca=
tion
branch avoids revoking the active key.

[ ... ]

> @@ -975,6 +1036,15 @@ static ssize_t dhchap_ctrl_secret_store(struct devi=
ce *dev,
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>  	flush_work(&ctrl->dhchap_auth_work);
>  	return count;
> +out_revoke:
> +	if (generated) {
> +		dev_dbg(ctrl->device, "revoke host key %08x\n",
> +			key_serial(key));
> +		key_revoke(key);
> +	}
> +	key_put(key);
> +	kfree_sensitive(dhchap_secret);
> +	return ret;
>  }

[Severity: Low]
This dev_dbg() message logs "revoke host key" instead of "revoke ctrl key".
Factoring the duplicated key validation, revocation, and out_revoke logic
between dhchap_secret_store() and dhchap_ctrl_secret_store() into a shared
helper would also prevent this kind of copy-paste mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D14
