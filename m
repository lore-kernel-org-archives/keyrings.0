Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416923;
	b=HZj6B1x8xdXLS4hfVyvoFWbONLcGzmBWh6gg02K/bs3vOd1WSVVV9MWvNp8rwQ6iAKoj
	 3NPvpCjwStwy2zgpKUaqDq1qaltp2W8q/SOhpcK1p2RV3Xj7T/Ov+fGLCM2gxmsq0ZBH7
	 ac72nAinKVHCkgEr5XeuP6V3b0YKaNgAYoEE2N2XQ3zkmCciKhDs0OxP1W7IUuaKcxpaq
	 UzZzCWbduwjaXu2BXxTP8zr0Ilmnt5v93x1Eybls3Kr7k4LrDu+XGrBTqP+cWJ+C9CUSG
	 me/Aqvzbu+HecdeO5757iRyKvyNlGpNxfp4D9i4XExZBoy/8edyupQmc4u2z0WmZ24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ACcsvPGDwBwRbku8wTu5gGrtEXHdDFUjsXtjNzTYqrQ=;
	b=xB4DNOn+2f4tS/ttddFUTQg9Soo4zCe6aOV/OkoKljaJNrv05ZwspF9DoaK2hV9Omj5H
	 XHJHv71jv67HaH+UE7dZjPHEgP7a/BNNhr4KoeqII+a7mkWJVezCSizdL/Qu/5/OaNEcI
	 FO19IckWAyVVtL+TQ9QR4ieIBVUMXiZU0EI8zc+i5+yiLMmA6HAa0dGuOkT6GEZPT6ufe
	 0sJsUcjsrEhAtgLiS5CSKVUdJzDo6DMO+Lb9UvLBm1kc4C7jZJo+bf7zzq4R1wxvHZBAC
	 n3ovXvccK46y87a7IbqPyFouh49c4zqHDazGPrE9vaH+oMmEn/00ANETaSyVrmLt8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hVZqvGNW;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236C7606A31F;
	Wed, 16 Dec 2026 10:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hVZqvGNW
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8US3a3252363;
	Wed, 16 Dec 2026 10:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ACcsvP
	GDwBwRbku8wTu5gGrtEXHdDFUjsXtjNzTYqrQ=; b=hVZqvGNWe24Ycxfq4c+trf
	oiKChsRvtTRTFVPMJRTylttI8sWGDcrboRN0+G+iV4ouTCKEUkgg+5666420NOfZ
	/XbU9r3auOHZf3Ux9wxrLQby/2OJteLvH8Efn3sKjyZRYy5lLCQgYsOBhokZ9nhK
	RRElXWb06cI74+NI4lduGtS08nkPijJRgKBhRR/uGX915JPaXtKh9Z5xqocco1Am
	sjJk8R0H6OBryeUrjq2sV33rZqBrwI9aQoeEPgwSTqVbrZL8VPXlP4eWnXkHGaNZ
	zSEmSr/25/8qnWgZ8RE1RDO/M7qOFkusvMzHBCq932JATif1U+ZhE0tsYcFMWf7g
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmmmnx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:31 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JJNS3681022;
	Wed, 16 Dec 2026 10:28:30 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptcvdv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:30 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGASTQY9110072
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:28:29 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A063858052;
	Wed, 16 Dec 2026 10:28:29 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB19458056;
	Wed, 16 Dec 2026 10:28:24 +0000 (GMT)
Received: from [9.67.109.149] (unknown [9.67.109.149])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:28:24 +0000 (GMT)
Message-ID: <d365a08f-150e-47ac-b792-6c36152c7df4@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:58:23 +0530
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 9/9] pseries/plpks: expose PKWM wrapping key management
 to userspace via sysfs
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-10-ssrish@linux.ibm.com>
 <sashiko-outbox-270291@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-270291@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2267cf cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6KkfciRT_H7KLKrVmzUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: NiOZdpVC7fnoxe82F6MnOOK4_bFNorwj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX3LamFJHa8scX
 JdaobXCHhUkthZMOUs6VK5SILlqXQw4qOPWkNrbFqvec5lzYo+chgm1TRUhSj/Qw8DNZFoY1jxc
 Q1aknmZKl1eZcFRAcNdnB37V2xxfAkQ=
X-Proofpoint-GUID: Q-nhj8BK1JRE6XXgWo4UIu2EcLMKp5QZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXywAxUcyWAlvn
 nqKWYptDKrcBZPWYeYtuZnuxmQO8zibSu7OQ8mlQegNpt6r5kltd4dcYptVFiMmgta7VBIGlzAG
 B7ZzVgb+OyVWI7UgjMN9bybiZ6IxMgSgnISLJ3LYjDg9oFkUcaducJDunro5iBbI62t+yow4oDn
 MqJBbL/XC1RJuZtszUGNfzWfqLRp80MkkDkh/c+eu5tEfhtRcDwitSOoEWAo4YOsmsGjRruhKOq
 Pz5VAccJkl9Z19nmT07QevaWKsHmbP3GTxgehln0iWbQ+TGtio4pMi/4zTrwzrjNiwEyjZL6laB
 lrS9047seGaB3Di41zpAF/xW41NRJvDh3Yp/68ChB3/UpxTe5qQt8wkIfbdW8weJpkhpOh3WmMV
 bZlLVcgVzj4VLbBlRzLWlaLtIzC9LGbieWUIGwFiPxeIq8WY2qDTE7p/KHbNSE8GHYrBKpaFO4x
 GHTaQbNozRK973Y+mCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160039

Hi,
thanks for the review.

On 12/15/26 2:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] pseries/plpks: unvalidated PLPKS labels in
>    wrapkey_populate_keys()
> - [Medium] pseries/plpks: missing availability and wrap checks in
>    wrapkey_sysfs_init()
> - [Medium] pseries/plpks: ignored label-load error in
>    wrapkey_populate_keys()
> - [Medium] pseries/plpks: orphaned sysfs entry on delete_store() timeout
>    or ENOENT
> - [Medium] pseries/plpks: stranded active key on create_store() flush
>    timeout
> - [Low] pseries/plpks: commit message contradicts ABI doc on revoked key
>    unseal
> - [Low] pseries/plpks: broken !PSERIES_PLPKS stub for
>    plpks_init_child_kobj()
> - [Low] pseries/plpks: missing kobject_del() on error path in
>    wrapkey_sysfs_init()


Valid, to be addressed in v8:
- [Medium] pseries/plpks: unvalidated PLPKS labels in
   wrapkey_populate_keys()
- [Medium] pseries/plpks: missing availability and wrap checks in
   wrapkey_sysfs_init()
- [Medium] pseries/plpks: ignored label-load error in
   wrapkey_populate_keys()
- [Medium] pseries/plpks: orphaned sysfs entry on delete_store() timeout
   or ENOENT
- [Low] pseries/plpks: commit message contradicts ABI doc on revoked key
   unseal


Not changed:
- [Medium] pseries/plpks: stranded active key on create_store() flush
   timeout. create_store() reports the failure and does not expose a key
   whose persistence is unconfirmed.
- I don't see the remaining findings as bugs in this series, so I'm
   leaving them as is.


Thanks,
Srish.


> --
>
> commit 95bd37a389e0420c93810916e7af6176ade1c1a0
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> pseries/plpks: expose PKWM wrapping key management to userspace via sysfs
>
> This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey for
> creating, revoking, unrevoking, and deleting user-created PKWM wrapping
> keys, along with its ABI documentation and Kconfig option.
>
>> diff --git a/Documentation/ABI/testing/sysfs-firmware-plpks b/Documentation/ABI/testing/sysfs-firmware-plpks
>> index cba061e4eee2a..b457009121cc6 100644
>> --- a/Documentation/ABI/testing/sysfs-firmware-plpks
>> +++ b/Documentation/ABI/testing/sysfs-firmware-plpks
> [ ... ]
>
>> +What:		/sys/firmware/plpks/wrapkey/keys/<label>/state
>> +Date:		November 2026
>> +Contact:	Srish Srinivasan <ssrish@linux.ibm.com>
>> +Description:	(RW) Read or change the state of the wrapping key identified by
>> +		<label>.
>> +
>> +		Reading the attribute returns one of the following values:
>> +
>> +			active
>> +			revoked
>> +
>> +		A revoked wrapping key cannot be used for seal or unseal
>> +		operations until it is unrevoked.
> [Severity: Low]
> Does revoking a wrapping key block both seal and unseal, or only wrap/seal?
>
> This ABI description says a revoked key cannot be used for seal or unseal
> operations, while the commit message says revoked wrapping keys cannot be
> used for wrap operations until unrevoked.  The two should agree on whether
> unseal (H_PKS_UNWRAP_OBJECT) is also blocked.
>
>> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/plpks.h
>> index abf8a71cf3f29..fa0380560f122 100644
>> --- a/arch/powerpc/include/asm/plpks.h
>> +++ b/arch/powerpc/include/asm/plpks.h
> [ ... ]
>
>> @@ -151,6 +156,10 @@ static inline void plpks_early_init_devtree(void) { }
>>   static inline int plpks_populate_fdt(void *fdt) { BUILD_BUG(); }
>>   static inline int plpks_config_create_softlink(struct kobject *from)
>>   						{ return 0; }
>> +static inline int plpks_init_child_kobj(struct kobject *kobj,
>> +					const struct kobj_type *ktype,
>> +					const char *name)
>> +						{ return 0; }
>>   #endif // CONFIG_PSERIES_PLPKS
> [Severity: Low]
> Should the !CONFIG_PSERIES_PLPKS stub for plpks_init_child_kobj() be
> removed, or return an error after initializing kobj?
>
> The real plpks_init_child_kobj() in plpks-sysfs.c calls kobject_init() and
> returns -ENODEV when plpks_kobj is absent.  Returning 0 without calling
> kobject_init() leaves a caller with an uninitialized kobject, which would
> trigger a kobject_put() warning and leak kobj.
>
> In addition, linux/kobject.h is only included inside #ifdef
> CONFIG_PSERIES_PLPKS, so referencing struct kobject and struct kobj_type
> here makes asm/plpks.h non-self-contained when CONFIG_PSERIES_PLPKS is
> disabled.  Since there are no !CONFIG_PSERIES_PLPKS callers, omitting this
> stub avoids both issues.
>
>> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
>> new file mode 100644
>> index 0000000000000..b437f0d37ffb4
>> --- /dev/null
>> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> [ ... ]
>
>> +static void wrapkey_populate_keys(void)
>> +{
>> +	u8 *obj_labels_buf = NULL, *entry;
>> +	u64 obj_labels_count = 0, i;
>> +	u16 obj_label_len, namelen;
>> +	const char *label;
>> +	int rc;
>> +
>> +	rc = plpks_get_object_labels(&obj_labels_buf, &obj_labels_count,
>> +				     PLPKS_WRAPKEY_COMPONENT);
>> +	if (rc) {
>> +		pr_err("Retrieving object labels failed. rc=%d\n", rc);
>> +		return;
>> +	}
> [Severity: Medium]
> Should wrapkey_populate_keys() return an error to wrapkey_sysfs_init()
> when plpks_get_object_labels() fails?
>
> Ignoring the failure leaves /sys/firmware/plpks/wrapkey exposed with an
> empty keys/ directory that is out of sync with PLPKS.  Any pre-existing
> wrapping keys become invisible and cannot be revoked, unrevoked, deleted,
> or recreated through sysfs.
>
>> +
>> +	entry = obj_labels_buf;
>> +	for (i = 0; i < obj_labels_count; i++) {
>> +		obj_label_len = get_unaligned_be16(entry);
>> +		namelen = obj_label_len - PLPKS_MAX_LABEL_ATTR_SIZE;
>> +		label = (const char *)entry + PLPKS_OBJLABEL_LEN_FIELD_SIZE +
>> +			PLPKS_MAX_LABEL_ATTR_SIZE;
>> +		entry += PLPKS_OBJLABEL_LEN_FIELD_SIZE + obj_label_len;
>> +
>> +		if (!namelen)
>> +			continue;
>> +
>> +		if (namelen == strlen(PLPKS_DEFAULT_WRAPKEY_LABEL) &&
>> +		    !memcmp(label, PLPKS_DEFAULT_WRAPKEY_LABEL, namelen))
>> +			continue;
>> +
>> +		rc = wrapkey_key_add(label, namelen);
>> +		if (rc)
>> +			pr_err("Failed to add <%.*s>. rc=%d\n", namelen, label,
>> +			       rc);
>> +	}
> [Severity: Medium]
> Can wrapkey_populate_keys() create broken or aliased sysfs entries from
> unvalidated PLPKS labels?
>
> plpks_get_object_labels() filters only by the PLPKSWR component prefix, so
> an existing PLPKS object with metadata->os != PLPKS_VAR_LINUX, a name
> longer than PLPKS_MAX_NAME_SIZE, or non-alphanumeric characters is still
> passed straight to wrapkey_key_add().
>
> Because state_show(), state_store(), and delete_store() hardcode
> PLPKS_VAR_LINUX and wrapkey_prepare_var() rejects non-alphanumeric or
> overlong names, such entries cannot be deleted and can target the wrong
> key or block creating a Linux key with -EEXIST.  Labels containing '/' are
> also silently rewritten to '!' by kobject_set_name_vargs(), and embedded
> NUL bytes truncate the kobject name, causing kobject_name(kobj) to diverge
> from the underlying PLPKS label.
>
> Validating metadata->os, namelen, and is_wrapkey_label_alnum() before
> adding each key, and logging with %*pE instead of %.*s on error, would
> keep keys/ consistent with the rest of the interface.
>
> [ ... ]
>
>> +static ssize_t create_store(struct kobject *kobj, struct kobj_attribute *attr,
>> +			    const char *buf, size_t count)
>> +{
> [ ... ]
>
>> +	rc = plpks_gen_wrapping_key(&var);
>> +	if (rc) {
>> +		pr_err("creation of wrapping key <%s> failed. rc = %d\n",
>> +		       (char *)var.name, rc);
>> +		goto out_unlock;
>> +	}
> [Severity: Medium]
> Can a flush failure in plpks_gen_wrapping_key() strand an active wrapping
> key in PLPKS without a sysfs entry?
>
> After H_PKS_GEN_KEY succeeds, plpks_gen_wrapping_key() calls
> plpks_confirm_object_flushed(), which can return -ETIMEDOUT while the new
> key remains active in PLPKS.  Jumping to out_unlock here skips both
> wrapkey_key_add() and rollback, leaving the key unmanageable until reboot:
> it has no keys/<label>/state to revoke it, delete_store() rejects active
> keys with -EPERM, and create_store() fails with -EEXIST.
>
> [ ... ]
>
>> +static ssize_t delete_store(struct kobject *kobj, struct kobj_attribute *attr,
>> +			    const char *buf, size_t count)
>> +{
> [ ... ]
>
>> +	rc = plpks_del_wrapping_key(&var);
>> +	if (rc) {
>> +		pr_err("deletion of wrapping key <%s> failed. rc = %d\n",
>> +		       (char *)var.name, rc);
>> +	} else {
>> +		key_kobj = kset_find_obj(wrapkey_keys_kset, (char *)var.name);
> [Severity: Medium]
> Can delete_store() leave a permanently orphaned keys/<label> directory if
> plpks_del_wrapping_key() returns -ETIMEDOUT or -ENOENT?
>
> plpks_remove_var() calls plpks_confirm_object_flushed() after
> H_PKS_REMOVE_OBJECT, so a flush timeout returns -ETIMEDOUT even though the
> key was already removed from PLPKS.  Skipping kobject_del() on any error
> means retrying delete_store() fails with -ENOENT and again leaves key_kobj
> in wrapkey_keys_kset, blocking create_store() with -EEXIST until reboot.
>
> [ ... ]
>
>> +static __init int wrapkey_sysfs_init(void)
>> +{
>> +	int rc;
>> +
>> +	if (!plpks_revoke_is_supported()) {
>> +		pr_err("H_PKS_{UN}REVOKE_OBJECT interface not supported\n");
>> +		return -ENODEV;
>> +	}
> [Severity: Medium]
> Should wrapkey_sysfs_init() also check plpks_is_available() and
> plpks_wrapping_is_supported()?
>
> In _plpks_get_config(), wrapsupport and revokesupport are independent
> hypervisor flags, and trusted_pkwm_init() requires
> plpks_wrapping_is_supported().  Checking only plpks_revoke_is_supported()
> exposes /sys/firmware/plpks/wrapkey even when H_PKS_WRAP_OBJECT is
> unsupported (and the ABI doc omits that requirement as well).
>
> Omitting plpks_is_available() also logs a misleading pr_err about
> H_PKS_{UN}REVOKE_OBJECT on boot for every pSeries LPAR without PLPKS
> enabled.
>
> [ ... ]
>
>> +	wrapkey_keys_kset = kset_create_and_add("keys", NULL, wrapkey_kobj);
>> +	if (!wrapkey_keys_kset) {
>> +		rc = -ENOMEM;
>> +		goto out_put;
>> +	}
>> +
>> +	wrapkey_populate_keys();
>> +
>> +	return 0;
>> +
>> +out_put:
>> +	kobject_put(wrapkey_kobj);
>> +	wrapkey_kobj = NULL;
>> +	return rc;
>> +}
> [Severity: Low]
> Can out_put in wrapkey_sysfs_init() expose wrapkey_kobj while
> wrapkey_keys_kset is NULL under CONFIG_DEBUG_KOBJECT_RELEASE?
>
> plpks_init_child_kobj() has already registered wrapkey_kobj and its
> create/delete attributes in sysfs.  If kset_create_and_add() fails,
> kobject_put() without a preceding kobject_del() defers __kobject_del() by
> 1 to 4 seconds under CONFIG_DEBUG_KOBJECT_RELEASE, so a write to create or
> delete during that window calls kset_find_obj(wrapkey_keys_kset, ...) and
> triggers a NULL pointer dereference.
>
