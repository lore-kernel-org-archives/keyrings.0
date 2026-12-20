Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790442;
	b=Q70fM+tSqN/XfqVxJ4Ui10vttAsJ2/6k4vQtON3EIliMOtbsaoET20jBaCAfEadmY7G6
	 3nXsCHyxfgK47T6VCMu9YltTscRtDStXMtI7rleTHP54uXzm6Pw55h/LEZaxkcqEToYjH
	 UuBRznoxwgexaQK4y/2y1grIPhMFPJFXSrqzNRam1ReYPENJkAcjN9E2EW3zMoQU/wzg0
	 CsGfuNdKA98puZjk02n7x/cRntQvI/+JbBDEvkmeEJAjgsT+4aI1Qown8RWBxq39LI2Zf
	 ghEuTOkUS44//RmTmie3hEO1vGpGB4SknTZdYrEhkfS4laQzsNzF14LvVABVjoZzkFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ygrnrW/5Hc48zdguoxxf/sEb5Q/QsIa0aXXEXmqviF0=;
	b=2Sg/MEx1zOjo48rlQla7ytT4s2KwuyZMLcwEGrC75eF4L2ZbIlg8V6+IaHIgQYwcwl48
	 pTQMLne1dDPJO2YHkctEIJeytFQS649mAbCLBeiBAY8bz+1u6MQyvUWDIg8abTAEoCL6G
	 kOCWQYpncPI7cXf1C6PM2AKLkLHKl5NGSlJhgyx9Kwo3l+tE9HUR/CAAGKIv+/HcQlZkK
	 kQJiIZio7oqduSqXT5p+LSsUzBwKC82Se0eARee0djk31QiCqVsNeyq7OcfwLozlKfwcs
	 Yf7SBVI7vlwkuteK0Jy/yNLQSRVINcRvxi6DzuQ1MRPlJNDlJ4tYozSBI2ly+fS8Nvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFUbO29K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11982606A31A;
	Sun, 20 Dec 2026 18:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFUbO29K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ADF61F000D9;
	Sun, 20 Dec 2026 18:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790441;
	bh=ygrnrW/5Hc48zdguoxxf/sEb5Q/QsIa0aXXEXmqviF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HFUbO29KOWvswHQ6vPCkIWJGlxGo+S3QQOyHq7FCx4ERU9MNDXGOIQSxgA5wDdDRy
	 Z5YeJeIYWwlM/Ua4nr4WwDs/Yb4H9qGgBVKSPmgdFmSJwv2ULIiYOpTwOoWUMK7NLl
	 UdqzvWf18wxwrUxzDa2VZkLkH0AdTG8RsZ5NPVOVuAAKkXKceyw2PEVs8yAaVtqTx+
	 SFGKG8cNP6HpywU/6lK2uPwzDCxeSgpplzO7gq+VrFEYIjKk/HdaoJ7KQPGZF4yNdx
	 oOTQmLBdqIIWvKIU+zqogKfIWCrI7wz0z7AbEuR9DY9C7o19BeSn/g+MNQ2oaMZRZh
	 79+l3m65s9zzg==
Message-ID: <sashiko-outbox-280602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 9/9] pseries/plpks: expose PKWM wrapping key
 management to userspace via sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261220175139.503636-10-ssrish@linux.ibm.com>
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
 <20261220175139.503636-10-ssrish@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 18:14:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pseries/plpks: create_store() skips rollback on non-timeout
  flush errors
- [Low] pseries/plpks: wrapkey_populate_keys() omits PLPKS_MAX_NAME_SIZE
  check
--

commit 128da07904b4ddc2c07a202b9823d088c72769b3
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: expose PKWM wrapping key management to userspace via sysfs

This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey to
create, enumerate, revoke, unrevoke, and delete user-created PKWM
wrapping keys.

> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/=
powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> new file mode 100644
> index 0000000000000..e7f3f993f1aa1
> --- /dev/null
> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c

[ ... ]

> +static int wrapkey_populate_keys(void)
> +{

[ ... ]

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
> +		if (!is_wrapkey_label_alnum(label, namelen))
> +			continue;
> +
> +		rc =3D wrapkey_key_add(label, namelen);

[Severity: Low]
Should wrapkey_populate_keys() skip labels with namelen > PLPKS_MAX_NAME_SI=
ZE?

plpks_get_object_labels() only bounds entries by PLPKS_OBJLABEL_BUF_SIZE, s=
o a
pre-existing key on a hypervisor with maxobjlabelsize > 255 can exceed
PLPKS_MAX_NAME_SIZE.

Any such entry under keys/<label> cannot be queried, revoked, or deleted
through sysfs, because plpks_read_var(), construct_label(), and
wrapkey_prepare_var() all reject names longer than PLPKS_MAX_NAME_SIZE.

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
> +		if (rc =3D=3D -ETIMEDOUT)
> +			wrapkey_rollback(&var);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Can a non-timeout error from plpks_confirm_object_flushed() leave a newly
created wrapping key stranded without a sysfs entry?

After H_PKS_GEN_KEY succeeds, plpks_gen_wrapping_key() calls
plpks_confirm_object_flushed(), which returns pseries_status_to_err(rc) (su=
ch
as -EBUSY or -EIO) rather than -ETIMEDOUT on any non-zero hcall status.

Because create_store() only calls wrapkey_rollback() on -ETIMEDOUT, the
active key remains in PLPKS with no keys/<label> directory, so it cannot be
revoked, deleted, or recreated until reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220175139.5036=
36-1-ssrish@linux.ibm.com?part=3D9
