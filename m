Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843639;
	b=M2Eir0xWuleGEby1sOu4d50+L3kkV554aJp8Ezxw+TB6LYxhX/BoN1oI5NmQcgqFzK2Y
	 0sUYy1O6SI/2gndfMJ6GIneZiIyZMSpYt95SfdJTnwnWb6utNcinyCSwrgsdSwPQGpM/I
	 izH7OBja+g35Ufz4JVcOihJnMKEjrd6FyCHYvJn6D+JV+n3bPpasJ+Et2Bc6/AnfW7IB6
	 m3dbPb4SloWYCpGqUDFr+KKtURQ/OhyH5ogFkIYlLtu6hZUsa7/7FGUdoSNjOVGf4beDA
	 yPXNhXLbhkXN8bszYWQnT4Msc7vOv2CqoSQUTOtZruqrJsWdqemRxbmBpDb1N2EVyug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pvXChbuvqDd2qyXUckiJWPqMTk/EGWQvlCyE6PyaBH4=;
	b=U3T580LMY6LvPL8wc0zfXvZOO3YSnbr4FzFFRusY1tL2lwsVGK0U2mzy9cTBAY1uH2fx
	 4TRM1M0liADGhpy5dYEx08MGeqLgQI3qSjLCtzIt6dseZB9LsVDnQuGmJGnR2owfUqS6e
	 a9vAQ+bnZ+ZAZ2cfavBctxfIx4yD0U9k9D/f46T0l4KMzSUr7/LKF4IXa/GW1JDiPIJwQ
	 aNdxPT2wXnsE1DM+c1pwEdYWVtYFbXlEkeL26KoxXOdftv6tZb0B8TWe4F/V8RV4VNfgC
	 qS5UiAJfgKcTy/wZHPutTbrZgRqoPsNhhfvTsMrMQ19uRHN9mAcEy/N/n0v7OuZefTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XzbqHUCA;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BD1606A31A;
	Mon, 21 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XzbqHUCA
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80RO53876972;
	Mon, 21 Dec 2026 08:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pvXChb
	uvqDd2qyXUckiJWPqMTk/EGWQvlCyE6PyaBH4=; b=XzbqHUCAxlrXHbPMDRo2uV
	oSQQTQfa0YL53cAwDduQ30fhDoJyH41xWW0F3h2b69NfR5pjA1TGXXZfxJOi5xDF
	XFX8ykwotG0NprzjyvDn18a9ReqJMfQb1oSXjifv+1U4ErAiwrAYWb6s3w+Ys5bi
	W/gGrAI95S4UqTAAaOLziGmInCmXTHYMvq+J9SljJ4U06COY1rMVneJbf9Wcxw4T
	Skuq0s0nIVZyas78Gn/kb51TTHmnzRjY7/WmFUlZ2tx5l0vQfvj5Pr189uuuBuN4
	wVRMvWdp3lrYdza1n1vMuIUPQGkeeVkRQSdVR7SmwcQ0wlO0aR3lPqcGvSl8npng
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfn1w8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:59:57 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oLFu2365037;
	Mon, 21 Dec 2026 08:59:57 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvc64t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:59:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL8xtFL2753204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 08:59:55 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6720758051;
	Mon, 21 Dec 2026 08:59:55 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F22CA5805A;
	Mon, 21 Dec 2026 08:59:50 +0000 (GMT)
Received: from [9.67.84.197] (unknown [9.67.84.197])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 08:59:50 +0000 (GMT)
Message-ID: <1f58c402-8150-451e-b7b6-647d42cd724c@linux.ibm.com>
Date: Mon, 21 Dec 2026 14:29:49 +0530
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
Subject: Re: [PATCH v9 9/9] pseries/plpks: expose PKWM wrapping key management
 to userspace via sysfs
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
 <20261220175139.503636-10-ssrish@linux.ibm.com>
 <sashiko-outbox-280602@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-280602@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Rmvk1ks9fZV4UIpBNNmU9p2ZLsibMRsi
X-Proofpoint-GUID: MI6nbCUnxTo8Ov8MLdmeRM_EvJINV9OH
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b28ea8d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=jwk6eImKoywLHBJdVlMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX8mnl/ppEpzqK
 ynu0ZYNCZOnW4ffsGgXv+KeEkODMcm6Skj0s8T20KmuSqdpeKVUdaU7hsw62oqPeRAMlJHj2PUf
 LMaVOLWTjkIYLDghQ3+w4apaRCItPRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX+b1lIZ7opgrX
 AFU/wJFdCSRKBu2QIMCKeWnM2fz/MOW2bYdDgzHeAktrZbTeDqtDsYhirFzqRRBWWnmI5KVXA69
 p6CCvjeRR3V74hh62q0LvOH/yzrYq9Xhm0jWyYNXu7tSnvsqVzQnLEx0sf6h1W+qtJsn+8fNFNF
 +MYPRozVUB6OVqYkNK3lWRzJAnTpZTdJIebpL84Ne0mdUN2D14FA9G1QWcYtCJEpa5vT7MrsUvw
 0nvgP5KKzEQd5yuQqdcsdiekBvi7OkNrJUPybAD/4FjDG8+/E0tjtYQPTcsWQ8konwLFZUtmaG1
 o83E6UiHe/6Zi6QQKbanQbb5ivEjnxS/9Yi9zgsM+FB/9jX5mRYtaplYcImb9j1C98uqx243gob
 dXFXjRVdYX+DLcIQdMIgNxlucsWQh0ogt1diUwbD9bfWAAiTThZkgRQBU1fzNqVoLyLdc79umxT
 rxuUsdZA0XR/3Zg6AuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024


On 12/20/26 11:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pseries/plpks: create_store() skips rollback on non-timeout
>    flush errors
> - [Low] pseries/plpks: wrapkey_populate_keys() omits PLPKS_MAX_NAME_SIZE
>    check
> --
>
> commit 128da07904b4ddc2c07a202b9823d088c72769b3
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> pseries/plpks: expose PKWM wrapping key management to userspace via sysfs
>
> This commit adds a sysfs interface under /sys/firmware/plpks/wrapkey to
> create, enumerate, revoke, unrevoke, and delete user-created PKWM
> wrapping keys.
>
>> diff --git a/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
>> new file mode 100644
>> index 0000000000000..e7f3f993f1aa1
>> --- /dev/null
>> +++ b/arch/powerpc/platforms/pseries/plpks-wrapkey-sysfs.c
> [ ... ]
>
>> +static int wrapkey_populate_keys(void)
>> +{
> [ ... ]
>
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
> [Severity: Low]
> Should wrapkey_populate_keys() skip labels with namelen > PLPKS_MAX_NAME_SIZE?
>
> plpks_get_object_labels() only bounds entries by PLPKS_OBJLABEL_BUF_SIZE, so a
> pre-existing key on a hypervisor with maxobjlabelsize > 255 can exceed
> PLPKS_MAX_NAME_SIZE.
>
> Any such entry under keys/<label> cannot be queried, revoked, or deleted
> through sysfs, because plpks_read_var(), construct_label(), and
> wrapkey_prepare_var() all reject names longer than PLPKS_MAX_NAME_SIZE.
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
>> +		if (rc == -ETIMEDOUT)
>> +			wrapkey_rollback(&var);
>> +		goto out_unlock;
>> +	}
> [Severity: Medium]
> Can a non-timeout error from plpks_confirm_object_flushed() leave a newly
> created wrapping key stranded without a sysfs entry?


Yes, this is a valid finding. I will fix this.


>
> After H_PKS_GEN_KEY succeeds, plpks_gen_wrapping_key() calls
> plpks_confirm_object_flushed(), which returns pseries_status_to_err(rc) (such
> as -EBUSY or -EIO) rather than -ETIMEDOUT on any non-zero hcall status.
>
> Because create_store() only calls wrapkey_rollback() on -ETIMEDOUT, the
> active key remains in PLPKS with no keys/<label> directory, so it cannot be
> revoked, deleted, or recreated until reboot.
>
