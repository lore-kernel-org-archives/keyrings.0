Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326409;
	b=b3USw7nK1ADtRZQ9LJp96xUmQr2+z0EWCUyRy0wg9DufiZKHacqGS3kgZzGGmttxHb08
	 hxwqlvKhacvxrxX/csufDmd3EBEyp/ZkoG8ywcnXlbBh2QAGAW43x0qVeL1ZYkd/F7FjF
	 YcuPXt3eHVqixuejXdI0v6r0U1GQggqUkKbYpChS9Ff414wWEFsb+5US0SJxZgF1TAHvH
	 3p+nh9/ju4D+zQtkD0dNntDm4gacXyDnIgWYWss56vs7//7mvR8Sh2jAKKzmMTIvyYWH0
	 cBqTeqKVQ9ExmOWv9rWUFhN594Te9oF23ZpR5KSO/0zmrmHVhl1uu1depE+zPTzp5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8og5VhVW3HHDh69OJVF0dheEs3lDElyDshAWeyUuso=;
	b=5OjUiuUXH0F+EoyIbpQ874dW5p/cInU5kNp58MIX7Vq6w4g6SKatNyH/ObISb2IxvmGW
	 Qq+qIokuPuZNuqw3rxo8DW6NmIj4iOqkeafVn7M6lib8vJ2m7QeRntVzbByFRI2hp5XQR
	 F/crpJJuvXxMNgo5gFbGe7e3O5A2JUZ8d7Lr2Ng3h/ZELgkXewu/4HfpHeEvt3z+fEihq
	 HpZlVpRaQXD7F5zAJCiEPPVPzru2+JcaHz9yMF2sa2s9c2AdWyOQhHLzm/0Y6H9LKuE45
	 aFxkZr6ooy4mVuNx6r8SkejzayeBSzbX8vBLBc0W6X0w3eFAO2azqqiqTsdznEGETdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJRbSNm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1E5606A324;
	Tue, 15 Dec 2026 09:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJRbSNm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3792E1F01566;
	Tue, 15 Dec 2026 09:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326408;
	bh=h8og5VhVW3HHDh69OJVF0dheEs3lDElyDshAWeyUuso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJRbSNm6Ji7lWrma6NtYssfvvetOplX0670iYpTty1YxJrqMtz5zReLoUEdiknljb
	 0JtOq5oYsCjFTbj2Fh6Mxlwh0XP2rSYF1CWPhc/IWOZV4hh5b7lqXip+bYQvyY6N6c
	 C5ybupJropSuIu0k3L88ji7v8+D4eYXo6iqVg5CII8yBzEc3f9jo50D90GTcGYXwms
	 /GUc5ezi19yovr+Pkx2pblzOF2Syl5SgwMMeGIjIvtxGJKxn7z8GK8ltxjTHZD7Vxp
	 tOcO1J6zkmsKXVXoMmhJTApqll8UZ/TGwfGiYWsaePy00WAg+B6c+d+PG2Gcn1NOFW
	 jC12vVorXX6Ng==
Message-ID: <sashiko-outbox-270291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 9/9] pseries/plpks: expose PKWM wrapping key
 management to userspace via sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261215084516.445037-10-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-10-ssrish@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 09:20:07 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] pseries/plpks: unvalidated PLPKS labels in
  wrapkey_populate_keys()
- [Medium] pseries/plpks: missing availability and wrap checks in
  wrapkey_sysfs_init()
- [Medium] pseries/plpks: ignored label-load error in
  wrapkey_populate_keys()
- [Medium] pseries/plpks: orphaned sysfs entry on delete_store() timeout
  or ENOENT
- [Medium] pseries/plpks: stranded active key on create_store() flush
  timeout
- [Low] pseries/plpks: commit message contradicts ABI doc on revoked key
  unseal
- [Low] pseries/plpks: broken !PSERIES_PLPKS stub for
  plpks_init_child_kobj()
- [Low] pseries/plpks: missing kobject_del() on error path in
  wrapkey_sysfs_init()
--

commit 95bd37a389e0420c93810916e7af6176ade1c1a0
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: expose PKWM wrapping key management to userspace via sysfs

This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey for
creating, revoking, unrevoking, and deleting user-created PKWM wrapping
keys, along with its ABI documentation and Kconfig option.

> diff --git a/Documentation/ABI/testing/sysfs-firmware-plpks b/Documentati=
on/ABI/testing/sysfs-firmware-plpks
> index cba061e4eee2a..b457009121cc6 100644
> --- a/Documentation/ABI/testing/sysfs-firmware-plpks
> +++ b/Documentation/ABI/testing/sysfs-firmware-plpks

[ ... ]

> +What:		/sys/firmware/plpks/wrapkey/keys/<label>/state
> +Date:		November 2026
> +Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
> +Description:	(RW) Read or change the state of the wrapping key identifie=
d by
> +		<label>.
> +
> +		Reading the attribute returns one of the following values:
> +
> +			active
> +			revoked
> +
> +		A revoked wrapping key cannot be used for seal or unseal
> +		operations until it is unrevoked.

[Severity: Low]
Does revoking a wrapping key block both seal and unseal, or only wrap/seal?

This ABI description says a revoked key cannot be used for seal or unseal
operations, while the commit message says revoked wrapping keys cannot be
used for wrap operations until unrevoked.  The two should agree on whether
unseal (H_PKS_UNWRAP_OBJECT) is also blocked.

> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/=
plpks.h
> index abf8a71cf3f29..fa0380560f122 100644
> --- a/arch/powerpc/include/asm/plpks.h
> +++ b/arch/powerpc/include/asm/plpks.h

[ ... ]

> @@ -151,6 +156,10 @@ static inline void plpks_early_init_devtree(void) { }
>  static inline int plpks_populate_fdt(void *fdt) { BUILD_BUG(); }
>  static inline int plpks_config_create_softlink(struct kobject *from)
>  						{ return 0; }
> +static inline int plpks_init_child_kobj(struct kobject *kobj,
> +					const struct kobj_type *ktype,
> +					const char *name)
> +						{ return 0; }
>  #endif // CONFIG_PSERIES_PLPKS

[Severity: Low]
Should the !CONFIG_PSERIES_PLPKS stub for plpks_init_child_kobj() be
removed, or return an error after initializing kobj?

The real plpks_init_child_kobj() in plpks-sysfs.c calls kobject_init() and
returns -ENODEV when plpks_kobj is absent.  Returning 0 without calling
kobject_init() leaves a caller with an uninitialized kobject, which would
trigger a kobject_put() warning and leak kobj.

In addition, linux/kobject.h is only included inside #ifdef
CONFIG_PSERIES_PLPKS, so referencing struct kobject and struct kobj_type
here makes asm/plpks.h non-self-contained when CONFIG_PSERIES_PLPKS is
disabled.  Since there are no !CONFIG_PSERIES_PLPKS callers, omitting this
stub avoids both issues.

> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/=
powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> new file mode 100644
> index 0000000000000..b437f0d37ffb4
> --- /dev/null
> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

[ ... ]

> +static void wrapkey_populate_keys(void)
> +{
> +	u8 *obj_labels_buf =3D NULL, *entry;
> +	u64 obj_labels_count =3D 0, i;
> +	u16 obj_label_len, namelen;
> +	const char *label;
> +	int rc;
> +
> +	rc =3D plpks_get_object_labels(&obj_labels_buf, &obj_labels_count,
> +				     PLPKS_WRAPKEY_COMPONENT);
> +	if (rc) {
> +		pr_err("Retrieving object labels failed. rc=3D%d\n", rc);
> +		return;
> +	}

[Severity: Medium]
Should wrapkey_populate_keys() return an error to wrapkey_sysfs_init()
when plpks_get_object_labels() fails?

Ignoring the failure leaves /sys/firmware/plpks/wrapkey exposed with an
empty keys/ directory that is out of sync with PLPKS.  Any pre-existing
wrapping keys become invisible and cannot be revoked, unrevoked, deleted,
or recreated through sysfs.

> +
> +	entry =3D obj_labels_buf;
> +	for (i =3D 0; i < obj_labels_count; i++) {
> +		obj_label_len =3D get_unaligned_be16(entry);
> +		namelen =3D obj_label_len - PLPKS_MAX_LABEL_ATTR_SIZE;
> +		label =3D (const char *)entry + PLPKS_OBJLABEL_LEN_FIELD_SIZE +
> +			PLPKS_MAX_LABEL_ATTR_SIZE;
> +		entry +=3D PLPKS_OBJLABEL_LEN_FIELD_SIZE + obj_label_len;
> +
> +		if (!namelen)
> +			continue;
> +
> +		if (namelen =3D=3D strlen(PLPKS_DEFAULT_WRAPKEY_LABEL) &&
> +		    !memcmp(label, PLPKS_DEFAULT_WRAPKEY_LABEL, namelen))
> +			continue;
> +
> +		rc =3D wrapkey_key_add(label, namelen);
> +		if (rc)
> +			pr_err("Failed to add <%.*s>. rc=3D%d\n", namelen, label,
> +			       rc);
> +	}

[Severity: Medium]
Can wrapkey_populate_keys() create broken or aliased sysfs entries from
unvalidated PLPKS labels?

plpks_get_object_labels() filters only by the PLPKSWR component prefix, so
an existing PLPKS object with metadata->os !=3D PLPKS_VAR_LINUX, a name
longer than PLPKS_MAX_NAME_SIZE, or non-alphanumeric characters is still
passed straight to wrapkey_key_add().

Because state_show(), state_store(), and delete_store() hardcode
PLPKS_VAR_LINUX and wrapkey_prepare_var() rejects non-alphanumeric or
overlong names, such entries cannot be deleted and can target the wrong
key or block creating a Linux key with -EEXIST.  Labels containing '/' are
also silently rewritten to '!' by kobject_set_name_vargs(), and embedded
NUL bytes truncate the kobject name, causing kobject_name(kobj) to diverge
from the underlying PLPKS label.

Validating metadata->os, namelen, and is_wrapkey_label_alnum() before
adding each key, and logging with %*pE instead of %.*s on error, would
keep keys/ consistent with the rest of the interface.

[ ... ]

> +static ssize_t create_store(struct kobject *kobj, struct kobj_attribute =
*attr,
> +			    const char *buf, size_t count)
> +{

[ ... ]

> +	rc =3D plpks_gen_wrapping_key(&var);
> +	if (rc) {
> +		pr_err("creation of wrapping key <%s> failed. rc =3D %d\n",
> +		       (char *)var.name, rc);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Can a flush failure in plpks_gen_wrapping_key() strand an active wrapping
key in PLPKS without a sysfs entry?

After H_PKS_GEN_KEY succeeds, plpks_gen_wrapping_key() calls
plpks_confirm_object_flushed(), which can return -ETIMEDOUT while the new
key remains active in PLPKS.  Jumping to out_unlock here skips both
wrapkey_key_add() and rollback, leaving the key unmanageable until reboot:
it has no keys/<label>/state to revoke it, delete_store() rejects active
keys with -EPERM, and create_store() fails with -EEXIST.

[ ... ]

> +static ssize_t delete_store(struct kobject *kobj, struct kobj_attribute =
*attr,
> +			    const char *buf, size_t count)
> +{

[ ... ]

> +	rc =3D plpks_del_wrapping_key(&var);
> +	if (rc) {
> +		pr_err("deletion of wrapping key <%s> failed. rc =3D %d\n",
> +		       (char *)var.name, rc);
> +	} else {
> +		key_kobj =3D kset_find_obj(wrapkey_keys_kset, (char *)var.name);

[Severity: Medium]
Can delete_store() leave a permanently orphaned keys/<label> directory if
plpks_del_wrapping_key() returns -ETIMEDOUT or -ENOENT?

plpks_remove_var() calls plpks_confirm_object_flushed() after
H_PKS_REMOVE_OBJECT, so a flush timeout returns -ETIMEDOUT even though the
key was already removed from PLPKS.  Skipping kobject_del() on any error
means retrying delete_store() fails with -ENOENT and again leaves key_kobj
in wrapkey_keys_kset, blocking create_store() with -EEXIST until reboot.

[ ... ]

> +static __init int wrapkey_sysfs_init(void)
> +{
> +	int rc;
> +
> +	if (!plpks_revoke_is_supported()) {
> +		pr_err("H_PKS_{UN}REVOKE_OBJECT interface not supported\n");
> +		return -ENODEV;
> +	}

[Severity: Medium]
Should wrapkey_sysfs_init() also check plpks_is_available() and
plpks_wrapping_is_supported()?

In _plpks_get_config(), wrapsupport and revokesupport are independent
hypervisor flags, and trusted_pkwm_init() requires
plpks_wrapping_is_supported().  Checking only plpks_revoke_is_supported()
exposes /sys/firmware/plpks/wrapkey even when H_PKS_WRAP_OBJECT is
unsupported (and the ABI doc omits that requirement as well).

Omitting plpks_is_available() also logs a misleading pr_err about
H_PKS_{UN}REVOKE_OBJECT on boot for every pSeries LPAR without PLPKS
enabled.

[ ... ]

> +	wrapkey_keys_kset =3D kset_create_and_add("keys", NULL, wrapkey_kobj);
> +	if (!wrapkey_keys_kset) {
> +		rc =3D -ENOMEM;
> +		goto out_put;
> +	}
> +
> +	wrapkey_populate_keys();
> +
> +	return 0;
> +
> +out_put:
> +	kobject_put(wrapkey_kobj);
> +	wrapkey_kobj =3D NULL;
> +	return rc;
> +}

[Severity: Low]
Can out_put in wrapkey_sysfs_init() expose wrapkey_kobj while
wrapkey_keys_kset is NULL under CONFIG_DEBUG_KOBJECT_RELEASE?

plpks_init_child_kobj() has already registered wrapkey_kobj and its
create/delete attributes in sysfs.  If kset_create_and_add() fails,
kobject_put() without a preceding kobject_del() defers __kobject_del() by
1 to 4 seconds under CONFIG_DEBUG_KOBJECT_RELEASE, so a write to create or
delete during that window calls kset_find_obj(wrapkey_keys_kset, ...) and
triggers a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084516.4450=
37-1-ssrish@linux.ibm.com?part=3D9
