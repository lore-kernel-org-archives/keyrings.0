Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732814;
	b=OSLwf+LeFECKYxIuKiCNDXktx89csKdNGj8TkaEjDMMKFCXZ9vSaJHlGi9548CrY5U20
	 GF5/6P3pIhNsY4jivTLcR9jKlC2VCoEZ6fjbITAga6vpi8rOapE7Rr/THxtjzAA0HIHuU
	 AWr/rfwu7V7llkNzL+camSgt9XetS4qzD/15PrRZeO3l1WXXuY9vHxt4NOKmkocDCi25g
	 CVCwfUJISsrgwQIeKrGQTJaTXWcY/fs/a4HpQxGjJbmoSDB+pwusQRQCWpMJqgFE3mUy9
	 ys7RamhL7ZuMeh+rmumqDstAlPDYAQBuG5loPiVvgNmM3UdTGFvDubVAvGzA+F8mVDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qRErESOuOqkG298I+CYVOFljXpJGEAqfBQVX94Brsjo=;
	b=iJXZob/RD1FfLeeqc1uRQxn5cDNi1uq2sC9c5m6/PJTvq0mMlHhw8RWPlnRtNQ5eKbR0
	 Cg/TVCRHnkHF4fSAH6gSfelWYTnyFY5t11IArSpSofLfFZnVx599fcIjJQB277PX8oBmf
	 m0tCyfaFmbDg0j9AI2Y7f/r9h6X3v/6UoYjysGvWdRX5JQuiV6TMfkixAhI8ip+OrSGPP
	 MdptC3Q7KSEXoFClryDTHCZpUKywIDJWhePafkRV1BVQoCdRVDhFgvClaYG3XBSeZvIqD
	 6FB2QyGOyckc/GLJ4mXYCtjf8lHBlsRbCB3wBvg0X3BsXueWbQkQ0k2A7U0PSH+OXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="otjX/+4b";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66188606A32F;
	Sun, 20 Dec 2026 02:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66188606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=otjX/+4b
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK0LiBL1482086;
	Sun, 20 Dec 2026 02:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=qRErES
	OuOqkG298I+CYVOFljXpJGEAqfBQVX94Brsjo=; b=otjX/+4be4Kir7tUd0Jjlv
	nkOVPdK0gxMBVqxKfB8mTnDvcEWj3sX4bnH3OTGokoGeGNgvjxlXPDrUEVyp96qo
	kSEkUcdQtGXA0PiKa3Ip9aJNJvlMUSX/GoJL+q633RP7W8XfyFzD6bAMMzacfiwV
	U23Tst4An8AQxMdXkhUVsXKXGuRGV5XCoG/vYJ5fiUU2wW0YiTJOz5PLDVWFj0/3
	9umzF/G2M+EnMHk5qe0FbueUGiXFl+RxNL9JVYLIylaJV53DKDoDio+UR9yYkHnO
	RIMwIX87ZQJl8viZ2B5ZF1hQ4U3chHhbbn9FSnSyyPSaKKUeUvugg1FrPm2yVufg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4u58h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 02:13:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJN4SMh1053364;
	Sun, 20 Dec 2026 02:13:14 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jnkdett5n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 02:13:14 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK2DDM346399786
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 02:13:14 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7EB7581CE;
	Sun, 20 Dec 2026 02:13:13 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 641B9581CB;
	Sun, 20 Dec 2026 02:13:09 +0000 (GMT)
Received: from [9.67.74.240] (unknown [9.67.74.240])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 02:13:09 +0000 (GMT)
Message-ID: <d624b25a-22d2-4060-b182-4465698deb8e@linux.ibm.com>
Date: Sun, 20 Dec 2026 07:43:07 +0530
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
Subject: Re: [PATCH v8 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
 <20261216105019.981823-8-ssrish@linux.ibm.com>
 <sashiko-outbox-272954@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-272954@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAwNyBTYWx0ZWRfX6sQz9LisUMq3
 gT0H5k+BlErziOxMUiFK3pZNJs9jZZk4amHOBzzwsBpCudN8KQ6WBEhwPDiC0QeOWwUM1a3IUOn
 v0cwVt51SkDFt1ea1LQ4HzyBagNBFz4=
X-Proofpoint-GUID: 2uyrgZe5onIGlvOOz4GWJJiDoXbnZ-2h
X-Proofpoint-ORIG-GUID: JARs6JecidzJdCPJojHmkdF1dJO97yvB
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2739bc cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=r2RAwybZ32dvYu1HsLoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAwNyBTYWx0ZWRfXz+O2tWUdXptp
 7OjuwhpGlQXp5vRNbh/BpFHoQiLSSW3ie22CP4KHFqZ80KVE2qJE4Ys7AZftQTGhAkN6M/2c4kN
 83jhemrP3W8foluGyjIOY53GxVvTQ4nTKP0T8krV921HiDmyVEM0BjTqCiNg+ZX5kVm9+eb4HDR
 BKsIRlluJYMhfpi8Bcrm2hJyJ43QGtMeSVXCxdz3X4OyjNdkm03hDeobYci59NAM5BBRzA08dKI
 RgNaWrbQ4PdaZJ5Hgo+VKocb9Oy5ABv6M4QwN2ALSTfHJK+W1bmAfxNbrRiofE5cIa5C9A9N7gb
 M9FJueENZ/0osmKrQtFe3rrFFOADeQ6FzTXcfUJRwFKRdR8z9CA/rsdtt0H80SHKgdbo2SkjXWg
 48FUTWBIcW2jSKy37bMNdmCc8hDLn9YixSdROrkRd4SmRauMiQrA/A8cG5ceE7SNFOV9q6hbAMm
 kRYi8OLUaFBCeatY1zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200007


On 12/16/26 5:26 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] pseries/plpks: 64KB order-4 alloc in
>    plpks_is_wrapping_key_revoked()
> - [Medium] pseries/plpks: missing flush confirmation on revoke and
>    unrevoke
> - [Low] pseries/plpks: plpks_get_object_labels() leaks raw format
>    without byte length
> - [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
>    validation
> - [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
> - [Low] pseries/plpks: plpks_get_object_labels() churns and
>    over-allocates buffers
> - [Low] pseries/plpks: undisclosed removal of wrapping key check in
>    plpks_read_var()
> --
>
> commit e71fe3b53ed30c84fdd6e0f63e2862ffd825cea5
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> pseries/plpks: add HCALLs for PKWM wrapping key life cycle management
>
> This commit adds support for H_PKS_REVOKE_OBJECT, H_PKS_UNREVOKE_OBJECT,
> and H_PKS_GET_OBJECTLABELS along with kernel APIs to revoke, unrevoke,
> delete, query revocation status, and list labels for PKWM wrapping keys.
>
>> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/plpks.h
>> index 8b2ffb27db5a6..8259ca405639a 100644
>> --- a/arch/powerpc/include/asm/plpks.h
>> +++ b/arch/powerpc/include/asm/plpks.h
> [ ... ]
>
>> +int plpks_get_object_labels(u8 **output_buf, u64 *output_count,
>> +			    char *comp_prefix);
> [Severity: Low]
> Should plpks_get_object_labels() return parsed label names or at least
> an explicit output byte length instead of raw hypervisor records?
>
> Each entry copied into *output_buf is in the raw H_PKS_GET_OBJECTLABELS
> wire format (a 2-byte big-endian length followed by the file-private
> struct label_attr header and the name), and output_buf_offset is
> discarded before returning.  Callers have to open-code wire decoding
> and skip internal label metadata without a total byte-length bound.
> Returning structured entries such as struct plpks_var_name_list, or
> documenting the wire format alongside an output byte length, would keep
> the internal layout encapsulated in plpks.c.
>
>> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
>> index d5adc563f71f0..26105b7573bcd 100644
>> --- a/arch/powerpc/platforms/pseries/plpks.c
>> +++ b/arch/powerpc/platforms/pseries/plpks.c
> [ ... ]
>
>> @@ -315,6 +336,7 @@ static int _plpks_get_config(void)
>>   	signedupdatealgorithms = be64_to_cpu(config->signedupdatealgorithms);
>>   	wrappingfeatures = be64_to_cpu(config->wrappingfeatures);
>>   	wrapsupport = config->flags & PPC_BIT8(PLPKS_WRAP_INTERFACE_BIT);
>> +	revokesupport = config->flags & PPC_BIT8(PLPKS_REVOKE_INTERFACE_BIT);
>>   
>>   	// Validate that the numbers we get back match the requirements of the spec
>>   	if (maxpwsize < 32) {
> [Severity: Low]
> Can revokesupport stay true if PLPKS initialization fails?
>
> _plpks_get_config() sets revokesupport before the spec validation checks
> that follow, and neither the error path nor pseries_plpks_init() on a
> plpks_gen_password() failure clears it.  Later callers of
> plpks_revoke_wrapping_key() or plpks_unrevoke_wrapping_key() would then
> bypass the !plpks_revoke_is_supported() -ENXIO guard and proceed into
> construct_auth() with an uninitialized ospassword.
>
> [ ... ]
>
>> @@ -838,9 +860,6 @@ static int plpks_read_var(u8 consumer, struct plpks_var *var)
>>   	if (var->namelen > PLPKS_MAX_NAME_SIZE)
>>   		return -EINVAL;
>>   
>> -	if (var->policy & PLPKS_WRAPPINGKEY)
>> -		return -EPERM;
>> -
>>   	auth = construct_auth(consumer);
>>   	if (IS_ERR(auth))
>>   		return PTR_ERR(auth);
> [Severity: Low]
> Was removing the PLPKS_WRAPPINGKEY check from plpks_read_var()
> intentional?


This is not needed, will drop it.


>
> The commit message does not mention this change, which reverses commit
> 0d0eafedcaf4 ("pseries/plpks: fix error code for wrapping key reads").
> plpks_is_wrapping_key_revoked() passes a zero-initialized local
> read_var, so it does not trigger this check, and no other in-tree caller
> needs it removed.  If the removal is intended, it should be explained in
> the commit message or split out; otherwise it can be dropped.
>
> [ ... ]
>
>> +bool plpks_revoke_is_supported(void)
>> +{
>> +	return revokesupport;
>> +}
>> +EXPORT_SYMBOL_GPL(plpks_revoke_is_supported);
> [Severity: Low]
> Is there a data race on revokesupport when
> /sys/firmware/plpks/config/used_space is read concurrently with a revoke
> or unrevoke operation?
>
> CPU0                              CPU1
> used_space_show()
>    plpks_get_usedspace()
>      _plpks_get_config()
>        revokesupport = ...         plpks_revoke_wrapping_key()
>                                      plpks_revoke_is_supported()
>                                        return revokesupport;  <-- data race
>
> Both are plain unlocked accesses to the shared global, which will
> trigger KCSAN warnings.  Setting revokesupport once at init time or
> using READ_ONCE()/WRITE_ONCE() would avoid the race.
>
> [ ... ]
>
>> +	rc = plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
>> +			 virt_to_phys(label), label->size, objrevokeflags);
>> +
>> +	pseries_status = rc;
>> +	rc = pseries_status_to_err(rc);
>> +
>> +	if (rc) {
>> +		pr_err("H_PKS_REVOKE_OBJECT failed. pseries_status=%d, rc=%d\n",
>> +		       pseries_status, rc);
>> +	}
>> +
>> +	if (!rc || (rc == -EPERM && retbuf[0]))
>> +		var->policy = (u32)retbuf[0];
> [Severity: Medium]
> Do plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() need to
> call plpks_confirm_object_flushed() before returning success?
>
> Every other persistent object mutator in plpks.c
> (plpks_signed_update_var(), plpks_write_var(), plpks_remove_var(), and
> plpks_gen_wrapping_key()) waits for flush confirmation via
> plpks_confirm_object_flushed().  If PowerVM flushes policy changes
> asynchronously like those operations, a crash or power loss before flush
> completion could lose a revocation and leave a revoked wrapping key
> active.
>
> If H_PKS_REVOKE_OBJECT and H_PKS_UNREVOKE_OBJECT flush synchronously per
> PAPR, that guarantee should be documented here and in papr_hcalls.rst.
> If flush confirmation is added, var->policy will need to be captured
> from retbuf[0] before polling, without running the flush errno through
> pseries_status_to_err() again.
>
> [ ... ]
>
>> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var)
>> +{
>> +	struct plpks_var read_var = { 0 };
>> +	int rc;
>> +
>> +	if (!var || !var->name || !var->namelen)
>> +		return -EINVAL;
>> +
>> +	read_var.component = PLPKS_WRAPKEY_COMPONENT;
>> +	read_var.name = var->name;
>> +	read_var.namelen = var->namelen;
>> +	read_var.os = var->os;
>> +
>> +	rc = plpks_read_var(PLPKS_OS_OWNER, &read_var);
> [Severity: Medium]
> Does calling plpks_read_var() here cause an unnecessary 64KB order-4
> allocation on every revocation check?
>
> plpks_read_var() unconditionally allocates maxobjsize bytes with
> kzalloc() and wipes the buffer a second time via kfree_sensitive(), even
> though read_var.data is NULL and H_PKS_READ_OBJECT only returns a 4-byte
> policy on -EPERM.  On PLPKS v3+ systems where maxobjsize is 0xFFFF, that
> is a 64KB allocation (order-4 on CONFIG_PPC_4K_PAGES, above
> PAGE_ALLOC_COSTLY_ORDER) and 128KB of zeroing on every check, including
> under plpks_wrapkey_lock in plpks_del_wrapping_key().
>
> Under memory fragmentation this can stall in reclaim/compaction or fail
> with -ENOMEM, breaking revocation queries and key deletion.  Issuing
> H_PKS_READ_OBJECT with a small scratch buffer when only the policy is
> needed would avoid the costly allocation.
>
> [ ... ]
>
>> +	do {
>> +		labels_buf =
>> +			kzalloc(PLPKS_OBJLABEL_BUF_SIZE, GFP_KERNEL);
>> +
>> +		if (!labels_buf) {
>> +			rc = -ENOMEM;
>> +			goto out_free_output_buf;
>> +		}
> [ ... ]
>
>> +			output_buf_len += PLPKS_OBJLABEL_BUF_SIZE;
>> +
>> +			tmp_buf = krealloc(*output_buf, output_buf_len,
>> +					   GFP_KERNEL);
> [Severity: Low]
> Can plpks_get_object_labels() reuse labels_buf across H_CONTINUE
> iterations and grow *output_buf only when needed?
>
> Right now each iteration allocates and frees a 4KB labels_buf, and
> unconditionally grows physically contiguous *output_buf by 4KB before
> filtering by comp_prefix, without checking unused capacity or shrinking
> *output_buf at the end when *output_count is non-zero.  On keystores
> with many objects from other components, this can push *output_buf past
> PAGE_ALLOC_COSTLY_ORDER (32KB on 4K pages) and cause O(B^2) spare-byte
> zeroing in __do_krealloc() under init_on_alloc=1.
>
