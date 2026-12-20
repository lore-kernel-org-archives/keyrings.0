Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788752;
	b=0NzhvGadHHl7sPwbntrxWnhNIeyx8jZHOfyeuo2ty13oGAW9IKVwgRRee0oy8XBb3ejM
	 YqC2hVkmD85ieRLhq+j0prrhuR1O/tiV0BZm29Zlu7sInfUyZ9JM6Yq3idy13dmm23leW
	 bWsgyAjLVv5m62sKoGu8xHjsiaGshxwsr8ms/Or5JjrDEYpvWASRRoFPNQ29i2HB01Ns5
	 5Jx4ZfZ7wi4uSigpCkCONEkjW0DtUQ5+6kVa29aaFNfYNxMH8YRhwhirDrTQzrQHVx+PJ
	 t/YMfjl2SsQYZDushiHmeISXNKxcD8uKRsk8bS+ORFfqiLTIwMCS7YsJaeAUMG5SJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6v73sJ2duOv+MgpOL0ccTE9In+pxT3gSUDXI9w4QJE8=;
	b=tjk9BlUTuYSjDZg67hvIOvS+CL0MGtzMLqKdrYO5yiZHAwh5MM5F/DoAsN/el6YBC3+N
	 tVY94Xg/mPq/PuhWj7hzbhfjYHpP0HzgqL8WoInkVJpaSH2cZg7V70w7DgDibrO1eilPM
	 cfnPvTG6JrUQG989EeQRSU/038jWB8oapi/ZP1qY9Mtf9WLHjySKDR5tJ/TFAWOeyG7Jr
	 OMfVv1td8RB1nJvw1YoJE1jJgonu8fuB2wU4DzAMCjZJlCxhqtCSUOsl2S2ipzVUoNfOr
	 YLRgigt1l8P4sZ664nMQVmCh696ZBYsOHFIsKpKgKmIT09pUayLh7sTeAMe9lvvFK0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l9zwpFCo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF80606A32F;
	Sun, 20 Dec 2026 17:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l9zwpFCo
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE2R8x1281681;
	Sun, 20 Dec 2026 17:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=6v73sJ
	2duOv+MgpOL0ccTE9In+pxT3gSUDXI9w4QJE8=; b=l9zwpFCoCd3eUnmyyh0kgE
	jyE1YXWNRce9VOdvl3Z78X0yV1QOeC/EKM3IZAT74KkFlYc+4lIn1o4eSK71UVPQ
	proEvVrawMGuCKH3w57nd5hO3g4lJ89AqIVmipSAjpb4mQfLm5jjKEqtwZVlaUdK
	5PqSosXIb1RoHHcLGE3UdL/ojJ3uW7z64JtGnfDBZ75pS4PmwmK/MQ/JHHVTxBve
	hjt1U9hsfOdqdiB9nIGP109Zy0nbocPBj0TWYP4eSnyaXmRXnt4bV/I0TCVIqvNr
	YEARctmDHIxgv02F+mDJ95T06yqhDYh9WnJCv/4kL0H1jJYH0CAW1CC7L0oAQ+xA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkvynh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:45:38 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE4GqG1255676;
	Sun, 20 Dec 2026 17:45:37 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mva3r8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:45:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHjZwU36176262
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:45:36 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9BC4458058;
	Sun, 20 Dec 2026 17:45:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8AFE958057;
	Sun, 20 Dec 2026 17:45:31 +0000 (GMT)
Received: from [9.67.84.154] (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:45:31 +0000 (GMT)
Message-ID: <e4d275ba-2c7e-4564-8d0d-5dad3d3d9df8@linux.ibm.com>
Date: Sun, 20 Dec 2026 23:15:29 +0530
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
Subject: Re: [PATCH v8 9/9] pseries/plpks: expose PKWM wrapping key management
 to userspace via sysfs
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
 <20261216105019.981823-10-ssrish@linux.ibm.com>
 <sashiko-outbox-273010@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-273010@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX1tAFwHnkdXaO
 sB3rHJP5eetYtHSAkCJ3ywl+O2coxMnVSUiRNLDoCJGSnScJgg0ZclSRy9a0tridSYsKpty4xcJ
 nCG+SgapZHxtgyBtb+SgixjkpuVh9L/m/82d3uHGxbBz68hvJZXm8Js11nM/e4UtuP9WCwjvQpy
 R4ImYSrtAMDMWibtffBkoX6fJ0iIJuqieg0lQTCCAgZKr/UBlxXmJEgoWrbe3bYI1azFBzedAzw
 Tg8RcCSFjo1CmYsO3YmnKhh/m8K1YtmXB58XMs749OEtjTUIFRwIMUFnTsO5A+yeERh8UEWwTDS
 QuQT8dNcQTdo/fHN5cO7xYbB7WJh9FFbHRmMINFSG6JncGTF8lfUvBi5OZRr1PHp5j1Q0Tp+x/C
 6lSgWJXhhOVcSXhC0IkySoO/7za1ALG3Ti16cEVcpGJGTBCxm+H4mungMBTK+pvxvvtQOq9iOU7
 Ivcu/yto7zCrOoplstg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX4vzgT/qgTEAN
 T1LtTrudqbC348Osf3NQ4x5eCLCEadJ5KdLDre300/sZBx0T1wmrQsFfhPkWbqU4nrHAKlejSyr
 PQDJTamXwLvCvUDi5lstjG6d9nLTgPM=
X-Proofpoint-GUID: b_0uK_2F1BdweuNSv2k5u7DSWajp0p8f
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b281442 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=I9ka9hx-2-lErzWuTnMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: TnGkSO0_QQ3rHYOcl75dLaqjNWoUX4Fr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200049


On 12/16/26 5:54 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] pseries/plpks: unvalidated label metadata/length in
>    wrapkey_populate_keys()
> - [Medium] pseries/plpks: missing rollback in create_store() on flush
>    timeout
> - [Low] pseries/plpks: missing kobject_del() in wrapkey_sysfs_init()
>    error path
> --


I will fix these in v9.


>
> commit b8ca3dd9312ac9a68634314ae163c1710a4daa00
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> pseries/plpks: expose PKWM wrapping key management to userspace via sysfs
>
> This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey to
> create, list, revoke, unrevoke, and delete user-created PKWM wrapping
> keys.
>
>> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
>> new file mode 100644
>> index 0000000000000..e838f9896d12d
>> --- /dev/null
>> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
>> @@ -0,0 +1,389 @@
> [ ... ]
>
>> +static int wrapkey_populate_keys(void)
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
>> +		return rc;
>> +	}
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
>> +		if (!is_wrapkey_label_alnum(label, namelen))
>> +			continue;
>> +
>> +		rc = wrapkey_key_add(label, namelen);
>> +		if (rc)
>> +			pr_err("Failed to add <%.*s>. rc=%d\n", namelen, label,
>> +			       rc);
>> +	}
>> +
>> +	kfree(obj_labels_buf);
>> +	return 0;
>> +}
> [Severity: Medium]
> Should wrapkey_populate_keys() validate the label_attr metadata and check
> namelen against PLPKS_MAX_NAME_SIZE before calling wrapkey_key_add()?
>
> plpks_get_object_labels() filters entries only by metadata->prefix, while
> state_show(), state_store(), and delete_store() all hardcode
> PLPKS_VAR_LINUX and construct_label() assumes PLPKS_LABEL_VERSION and
> PLPKS_MAX_LABEL_ATTR_SIZE.  A PLPKSWR-prefixed object with a different
> metadata->os (such as PLPKS_VAR_COMMON) or header attributes would still
> be exposed under keys/<label>, causing state and delete operations to fail
> with -ENOENT or collide with a Linux key, and blocking create_store() with
> -EEXIST.
>
> In addition, if an alphanumeric label exceeds PLPKS_MAX_NAME_SIZE, it
> creates a keys/<label> directory whose state attribute fails with -EINVAL
> in construct_label() and which cannot be removed because
> wrapkey_prepare_var() rejects it with -ENAMETOOLONG.
>
> [ ... ]
>
>> +	rc = plpks_gen_wrapping_key(&var);
>> +	if (rc) {
>> +		pr_err("creation of wrapping key <%s> failed. rc = %d\n",
>> +		       (char *)var.name, rc);
>> +		goto out_unlock;
>> +	}
>> +
>> +	rc = wrapkey_key_add((char *)var.name, var.namelen);
>> +	if (rc) {
>> +		pr_err("adding sysfs entry for wrapping key <%s> failed. rc = %d\n",
>> +		       (char *)var.name, rc);
>> +
>> +		/* Do not leave a key that cannot be managed behind. */
>> +		if (plpks_revoke_wrapping_key(&var) ||
>> +		    plpks_del_wrapping_key(&var))
>> +			pr_err("rollback of wrapping key <%s> failed\n",
>> +			       (char *)var.name);
>> +		goto out_unlock;
>> +	}
> [Severity: Medium]
> Does create_store() strand an active wrapping key in PLPKS when
> plpks_gen_wrapping_key() returns -ETIMEDOUT?
>
> plpks_gen_wrapping_key() only returns -ETIMEDOUT from
> plpks_confirm_object_flushed() after H_PKS_GEN_KEY has already created the
> key.  Skipping rollback leaves the key active in PLPKS (and still usable
> by trusted_pkwm_seal()) without a keys/<label> directory, so userspace
> cannot revoke it, delete_store() fails with -EPERM, and retrying
> create_store() fails with -EEXIST until reboot.
>
> Rolling back via plpks_revoke_wrapping_key() and plpks_del_wrapping_key()
> on -ETIMEDOUT, as done for wrapkey_key_add() failures, would avoid leaving
> an unmanageable key behind.
>
> [ ... ]
>
>> +	rc = plpks_init_child_kobj(wrapkey_kobj, &wrapkey_ktype, "wrapkey");
>> +	if (rc)
>> +		goto out_put;
>> +
>> +	wrapkey_keys_kset = kset_create_and_add("keys", NULL, wrapkey_kobj);
>> +	if (!wrapkey_keys_kset) {
>> +		rc = -ENOMEM;
>> +		goto out_put;
>> +	}
>> +
>> +	rc = wrapkey_populate_keys();
>> +	if (rc)
>> +		goto out_unregister;
>> +
>> +	return 0;
>> +
>> +out_unregister:
>> +	kset_unregister(wrapkey_keys_kset);
>> +	wrapkey_keys_kset = NULL;
>> +out_put:
>> +	kobject_put(wrapkey_kobj);
>> +	wrapkey_kobj = NULL;
>> +	return rc;
>> +}
> [Severity: Low]
> Can the wrapkey_sysfs_init() error paths leave /sys/firmware/plpks/wrapkey
> exposed with wrapkey_keys_kset set to NULL under
> CONFIG_DEBUG_KOBJECT_RELEASE?
>
> After plpks_init_child_kobj() registers wrapkey_kobj and its create and
> delete attributes, both failure paths jump to out_put and call
> kobject_put(wrapkey_kobj) without kobject_del(wrapkey_kobj).  With
> CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() defers
> kobject_cleanup() and sysfs removal by 1 to 4 seconds.
>
> Because wrapkey_sysfs_init() runs at machine_late_initcall, a write to
> create or delete in that window reaches kset_find_obj(wrapkey_keys_kset,
> ...) with a NULL kset and triggers a NULL pointer dereference on
> kset->list_lock.  Calling kobject_del(wrapkey_kobj) before kobject_put()
> once plpks_init_child_kobj() has succeeded removes the sysfs entries
> synchronously.
>
