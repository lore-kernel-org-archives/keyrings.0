Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845054;
	b=I6hC7BmnlDLAaZFtTGeOblCk2fpCIyafFXPedXMiakoih0w8TGkK9KOwxmsjEEOe8dlW
	 owTRP+hREAHyQHKBCF/Sfva7eCvOrQ71mQSaJq6iJNxEZu6u8x3m9zb3KKedksSlG4oYp
	 E4lEGFGJRMX7ra4zhkbldIVx4QQj3HLrbDu1Au2Xj9CwfhjdQQRqf88zY2Q7ByFdL7zCQ
	 MX1SylLW7E21HtgLfc6C/7W4jSJGMq0hsASvP6+fSkvJySzJ1QJ9Z+Uue5yQOt/8xLap0
	 nEDnj9yTDOkpsh9qX3eSBjI/lMwBVRJTOqn1/UQEH3scK2bxXMTdkLlvbTIaUmCrJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yckssi9PSV/L46w5IZy9LXCBTQWbXX8uq6lgzmdDTnw=;
	b=BoewvLEoMUA6ci+vIbOza/Wx7dB/5epnKk8nAX1tjptRMbHNHbe0lfy2qR1lG5GH8RCE
	 d22lKCx+2F5dyuvfcfOnpqu3qPOLdKatZlsA/W2Vjld8AxK0Jcge+XFQYXQdJjPwTKs0J
	 rpP6yBNQNVMytoZNc11v/LA8e4bHUfn41Ao/eK6zqkfWXImLnIDxqoL2/H8od3c4qLMzv
	 p1IEfr2QJ1S0W5zTxY+lm+yxcHGKIyiZKeYHivcgb5buzv14TuIzeHzxL7FbLEmbeyyvI
	 vgE/LW173k3AZhTOfgHyrCA+4mWZ/Wo2oMLz3LqFXXlQNI7ECoIXsY96wQ4AvtHAXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf7inTrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE85606A31A;
	Mon, 21 Dec 2026 09:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf7inTrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C341F000D9;
	Mon, 21 Dec 2026 09:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845054;
	bh=Yckssi9PSV/L46w5IZy9LXCBTQWbXX8uq6lgzmdDTnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nf7inTrWDfUCaT5j4ff995AA1O6lZihPaAWXVL9ojZiZ1Tl//a+5x0Wud58pWZFLm
	 p/VIQGHkVVyle9TI6OSXh2rncJedS5A5wVflpuSO/ZdUbWEARFoTkTCrsn4tAfyBQU
	 ZjlX3Vb4YedFoSkkPYC8+SrsbCv/XgD5nQ4wjIOfbZh7Hfw4eLE4/k7meGHcj3X3tK
	 6HmJ9W8LuL2nVw5jIkxgJFY4c3neNGf6Cxs2w5BWX5d4uSyAE0I9YeqZWIpx/Z4cmy
	 XmdV134G7XEC5ZJKEnJ6E3aEjx1KDBJZjRseVSMezRjWLFiNFvrYIfcvP06MyEidcV
	 Ggo1BiJb48ebg==
Message-ID: <sashiko-outbox-281335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261221090402.848667-8-ssrish@linux.ibm.com>
References: <20261221090402.848667-1-ssrish@linux.ibm.com>
 <20261221090402.848667-8-ssrish@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 09:24:13 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] pseries/plpks: 64KB order-4 alloc in
  plpks_is_wrapping_key_revoked()
- [Medium] pseries/plpks: missing flush confirmation on revoke and
  unrevoke
- [Low] pseries/plpks: plpks_get_object_labels() leaks raw format
  without byte length
- [Low] pseries/plpks: duplicate hcall wrapper logic in revoke and
  unrevoke helpers
- [Low] pseries/plpks: unbounded H_CONTINUE loop in
  plpks_get_object_labels()
- [Low] pseries/plpks: plpks_get_object_labels() churns and
  over-allocates buffers
- [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
  validation
- [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
--

commit f4295b047c7d08f9d9019642bca54ab8fff96a25
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: add HCALLs for PKWM wrapping key life cycle management

This commit adds support for the H_PKS_REVOKE_OBJECT, H_PKS_UNREVOKE_OBJECT,
and H_PKS_GET_OBJECTLABELS hcalls in the pseries PLPKS driver, along with
exported helpers to revoke, unrevoke, delete, query revocation status of, a=
nd
list wrapping keys.

> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platfo=
rms/pseries/plpks.c
> index d5adc563f71f0..5202e6912b822 100644
> --- a/arch/powerpc/platforms/pseries/plpks.c
> +++ b/arch/powerpc/platforms/pseries/plpks.c

[ ... ]

> @@ -315,6 +336,7 @@ static int _plpks_get_config(void)
>  	signedupdatealgorithms =3D be64_to_cpu(config->signedupdatealgorithms);
>  	wrappingfeatures =3D be64_to_cpu(config->wrappingfeatures);
>  	wrapsupport =3D config->flags & PPC_BIT8(PLPKS_WRAP_INTERFACE_BIT);
> +	revokesupport =3D config->flags & PPC_BIT8(PLPKS_REVOKE_INTERFACE_BIT);
> =20
>  	// Validate that the numbers we get back match the requirements of the =
spec
>  	if (maxpwsize < 32) {

[Severity: Low]
Does assigning revokesupport before the spec validation checks leave it stu=
ck
true if PLPKS initialization fails?

If any validation check returns -EIO, or if plpks_gen_password() fails in
pseries_plpks_init(), revokesupport is never cleared.  Callers of
plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() then bypass t=
he
plpks_revoke_is_supported() guard and proceed into construct_auth() with
ospassword set to NULL and ospasswordlength set to 0.

[ ... ]

> +bool plpks_revoke_is_supported(void)
> +{
> +	return revokesupport;
> +}
> +EXPORT_SYMBOL_GPL(plpks_revoke_is_supported);

[Severity: Low]
Can revokesupport suffer a data race between _plpks_get_config() and
plpks_revoke_is_supported()?

CPU0                              CPU1
plpks_get_usedspace()
  _plpks_get_config()
    revokesupport =3D ...           plpks_revoke_wrapping_key()
                                    plpks_revoke_is_supported()
                                      return revokesupport; <-- data race

Reading /sys/firmware/plpks/config/used_space invokes _plpks_get_config()
without any lock, performing an unmarked store to revokesupport concurrently
with unmarked loads in plpks_revoke_is_supported().  This violates LKMM and
triggers KCSAN data-race reports under strict mode; setting capability flags
only during boot initialization (or using WRITE_ONCE()/READ_ONCE()) avoids
the concurrent plain access.

[ ... ]

> +int plpks_revoke_wrapping_key(struct plpks_var *var)
> +{

[ ... ]

> +	rc =3D plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
> +			 virt_to_phys(label), label->size, objrevokeflags);
> +
> +	pseries_status =3D rc;
> +	rc =3D pseries_status_to_err(rc);
> +
> +	if (rc) {
> +		pr_err("H_PKS_REVOKE_OBJECT failed. pseries_status=3D%d, rc=3D%d\n",
> +		       pseries_status, rc);
> +	}
> +
> +	if (!rc || (rc =3D=3D -EPERM && retbuf[0]))
> +		var->policy =3D (u32)retbuf[0];
> +
> +	kfree(label);
> +out:
> +	kfree_sensitive(auth);
> +	return rc;
> +}

[Severity: Medium]
Should plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() call
plpks_confirm_object_flushed() after H_SUCCESS?

Every other persistent object mutator in plpks.c (plpks_signed_update_var(),
plpks_write_var(), plpks_remove_var(), and plpks_gen_wrapping_key()) waits
for non-volatile flush confirmation via plpks_confirm_object_flushed().  If
the hypervisor flushes policy updates asynchronously, returning immediately
risks losing a revocation or unrevocation across a crash or power loss.

If PAPR guarantees synchronous persistence for these two hcalls, documenting
that in plpks.c and papr_hcalls.rst would clarify why flush confirmation is
omitted; otherwise, calling plpks_confirm_object_flushed() (without passing
its Linux errno through pseries_status_to_err() again) keeps durability
consistent with the sibling mutators.

[ ... ]

> +int plpks_unrevoke_wrapping_key(struct plpks_var *var)
> +{
> +	unsigned long retbuf[PLPAR_HCALL_BUFSIZE] =3D { 0 };
> +	struct plpks_auth *auth;
> +	struct label *label;
> +	u64 objrevokeflags =3D 0;
> +	int rc, pseries_status;
> +
> +	if (!var || !var->name || !var->namelen)
> +		return -EINVAL;
> +
> +	if (!plpks_revoke_is_supported())
> +		return -ENXIO;
> +
> +	if (plpks_is_default_wrapkey(var))
> +		return -EINVAL;
> +
> +	auth =3D construct_auth(PLPKS_OS_OWNER);
> +	if (IS_ERR(auth))
> +		return PTR_ERR(auth);
> +
> +	label =3D construct_label(PLPKS_WRAPKEY_COMPONENT, var->os, var->name,
> +				var->namelen);
> +	if (IS_ERR(label)) {
> +		rc =3D PTR_ERR(label);
> +		goto out;
> +	}
> +
> +	mutex_lock(&plpks_wrapkey_lock);
> +	rc =3D plpar_hcall(H_PKS_UNREVOKE_OBJECT, retbuf,
> +			 virt_to_phys(auth), virt_to_phys(label),
> +			 label->size, objrevokeflags);
> +	mutex_unlock(&plpks_wrapkey_lock);

[Severity: Low]
plpks_unrevoke_wrapping_key() duplicates almost all of
plpks_revoke_wrapping_key(), differing only in the hcall opcode, the
default-key error code (-EINVAL vs -EPERM), and taking plpks_wrapkey_lock
around the hcall.  Could the shared logic be factored into a single static
helper (similar to plpks_read_var()) so future fixes do not diverge between
the two paths?

[ ... ]

> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var)
> +{
> +	struct plpks_var read_var =3D { 0 };
> +	int rc;
> +
> +	if (!var || !var->name || !var->namelen)
> +		return -EINVAL;
> +
> +	read_var.component =3D PLPKS_WRAPKEY_COMPONENT;
> +	read_var.name =3D var->name;
> +	read_var.namelen =3D var->namelen;
> +	read_var.os =3D var->os;
> +
> +	rc =3D plpks_read_var(PLPKS_OS_OWNER, &read_var);

[Severity: Medium]
Can plpks_is_wrapping_key_revoked() avoid a 64KB order-4 allocation and 128=
KB
of zeroing on every revocation check?

Routing this policy-only query with read_var.data =3D=3D NULL through
plpks_read_var() unconditionally runs kzalloc(maxobjsize, GFP_KERNEL) and
then kfree_sensitive(output) even when H_PKS_READ_OBJECT returns -EPERM and
writes no object data.  On PLPKS v3+ systems where maxobjsize is 0xFFFF, th=
at
is a 64KB physically contiguous allocation (order-4 on 4KB-page kernels,
above PAGE_ALLOC_COSTLY_ORDER).

Under memory fragmentation this can stall in compaction or fail with -ENOME=
M,
breaking revocation queries and plpks_del_wrapping_key() (which runs this
while holding plpks_wrapkey_lock).  Issuing H_PKS_READ_OBJECT directly with=
 a
small scratch buffer for policy-only queries would avoid the high-order
allocation.

[ ... ]

> +int plpks_get_object_labels(u8 **output_buf, u64 *output_count,
> +			    char *comp_prefix, u8 os)
> +{

[ ... ]

> +			/* H_CONTINUE with a zero continuetoken is invalid */
> +			if (rc =3D=3D -EAGAIN && !retbuf[1]) {
> +				rc =3D -EIO;
> +				goto out_free_labels_buf;
> +			}
> +
> +			/*
> +			 * Setting an incorrect continuetoken upon
> +			 * receiving H_CONTINUE would result in H_P2. Since
> +			 * the continuetoken is being set to the expected
> +			 * value from the previous call, H_P2 must not be
> +			 * returned.
> +			 */
> +			continuetoken =3D retbuf[1];

[Severity: Low]
Can the H_CONTINUE loop in plpks_get_object_labels() run until memory
exhaustion if the hypervisor fails to make progress?

The loop only rejects a zero continuetoken and a zero labels_count, without
checking whether retbuf[1] changed from the previous continuetoken or cappi=
ng
total iterations or output_buf_len (for example against totalsize).  If a
buggy hypervisor repeats a non-zero continuetoken with labels_count > 0, ea=
ch
iteration grows *output_buf by 4KB via kvrealloc() until allocation fails
with -ENOMEM or triggers the OOM killer.

[ ... ]

> +			output_buf_len +=3D PLPKS_OBJLABEL_BUF_SIZE;
> +
> +			tmp_buf =3D kvrealloc(*output_buf, output_buf_len,
> +					    GFP_KERNEL);

[Severity: Low]
Can plpks_get_object_labels() reuse labels_buf across iterations and avoid
unconditional linear kvrealloc() growth on every batch?

labels_buf is allocated with kzalloc() and freed with kfree() on every
H_CONTINUE iteration instead of being allocated once before the loop.  In
addition, *output_buf is grown by 4KB via kvrealloc() before filtering each
batch, ignoring remaining unused capacity (output_buf_len -
output_buf_offset).  Once kvrealloc() falls back to vmalloc, each
page-crossing linear +4KB step in vrealloc_node_align_noprof() performs a n=
ew
vmalloc, copies the entire previous buffer, and vfrees the old one, resulti=
ng
in O(K^2) copying across K batches.

[ ... ]

> +				if (!memcmp(metadata->prefix, prefix,
> +					    PLPKS_OBJLABEL_PREFIX_LEN) &&
> +				    metadata->version =3D=3D PLPKS_LABEL_VERSION &&
> +				    metadata->os =3D=3D os &&
> +				    metadata->length =3D=3D
> +					PLPKS_MAX_LABEL_ATTR_SIZE) {
> +					memcpy(*output_buf + output_buf_offset,
> +					       labels_buf + labels_buf_offset,
> +					       obj_label_entry_size);
> +
> +					output_buf_offset +=3D
> +						obj_label_entry_size;
> +					(*output_count) +=3D 1;
> +				}

[Severity: Low]
Should plpks_get_object_labels() hide the raw hypervisor wire format or at
least return the populated byte length?

Matching entries are copied verbatim in raw H_PKS_GET_OBJECTLABELS wire
format (a 2-byte big-endian length followed by the file-private 16-byte
struct label_attr and name bytes), while output_buf_offset is discarded
before returning and the kernel-doc does not describe this binary layout.
Callers cannot bounds-check *output_buf by total byte length and must
manually decode internal hypervisor records and skip private label metadata,
contrary to construct_label()'s contract that label attributes are internal
to plpks.c.

Returning structured names (such as struct plpks_var_name_list already
defined in asm/plpks.h) or stripping struct label_attr and returning the by=
te
length would keep the wire format encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221090402.8486=
67-1-ssrish@linux.ibm.com?part=3D7
