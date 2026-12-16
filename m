Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416905;
	b=RMiBaovBKj2PNt2tMMMZX+5ilt+cb970Zgf0FK6i5EP0fw6i/wB2hk0ixf544m11Sqrt
	 bo3vQjqKBVWYQA+f+jGLOYJzLaBbevZNS2CeO3fxw4qqrK4Wss8c4+6h1FnP6YcV48kA/
	 PZTli5boWSLA7Ua2OGTrbgHXFcONHjTQ/XXwv//9iA0TGM3R/7uMk0iaTogYlX1Yy0m8f
	 GS9bgNy047xXAvcQY8Yi8crzlU8vjU6ClzVt/igndE4oVOXA1IODZ92jO1UjgZ+19xkYn
	 qW9yLEDfeLQvGD4xBS0LzqRmlaqmKNhb51JSlqOfbXGFMbCZoeB3P3YQUUyTmitW49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tu3hOENP38gKRfLocZiiSgiTKlCWk3Yrzwiv5YCifug=;
	b=ziRQ/cyYGHWfbebyyOYZIyaIJozh9iMUTE129te75pECJwp+kpakAt9rzea1vZt2o7yq
	 Wi2zn5yrUIaWrf7nWtxI7gGLVg70XP85oddGJBDBivhIIfAfmmzQX0J5NXtGgq9jXwWLt
	 ABrRptuASEoSKLQhGgvZ0nJyLHOlNpl2FNq0PYaMXxX1gVSaSkJZsyZaUn1mZd/RWIgVu
	 6jfPjvVxPQgLk+eUyGm6y0GLUsKkWFuhHE8M7/exVkgt4JNT234UyLXBaZLXgIv2SeIMH
	 sOB+sDY1PZMffZqd2G7joPAZ2AD/9jmMDpYAVK0CvcgSSsCh/BxBQipWiHSROOXGSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="aAY71kp/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261C6606A321;
	Wed, 16 Dec 2026 10:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261C6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aAY71kp/
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UGSg3191016;
	Wed, 16 Dec 2026 10:28:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Tu3hOE
	NP38gKRfLocZiiSgiTKlCWk3Yrzwiv5YCifug=; b=aAY71kp/UtSwOwXkKXsLMP
	rCHQYfVUoOPVw5LPko+1RijL7vJpO76ke22bC17Hk9S3LLyCrxozlSfC+3LDRNQ9
	k67YwbK/eYzZYGgCj046wEf20WkySHt+TLWoAy7lsiaY48Y1s3MSxM4pMq35+dUm
	+RJ1a4WXfMzU2XIovrv4zhj/YwDf1mNf2F8SBMdbprEU9a689ehiA3K0P1T3YzIB
	z56qOiwpUrYxeHtr/ZQ4X7sB+iwG/slE9rmZGs/kjiIDeDNLs9wwhtSA/DhGjJ1E
	4a1nlkKhHNbztrrwqe4bBD4kSt/tt3FE33Hkr1v2/to0x2LRF3Ov5uJ8L+X+BtWA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwd8k9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JNiw3073950;
	Wed, 16 Dec 2026 10:28:03 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf8nk5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:03 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAS18K7733874
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:28:01 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 908EB58052;
	Wed, 16 Dec 2026 10:28:01 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70F0158056;
	Wed, 16 Dec 2026 10:27:55 +0000 (GMT)
Received: from [9.67.109.149] (unknown [9.67.109.149])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:27:55 +0000 (GMT)
Message-ID: <cb00facc-589c-42bb-b47c-23cd3a2cba6e@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:57:53 +0530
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
Subject: Re: [PATCH v7 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-8-ssrish@linux.ibm.com>
 <sashiko-outbox-270292@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-270292@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b2267b4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=oqk6mDfpkv__PDQ_JFsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: MDVYBlra2cv0TvI-vCZsTVqwxsZq201A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXyG3lDw/KnKXA
 aqRyavjFvQ6jJFbQIyFxvIcnCtrZSFTUxbVrYqdQUipYMGibSfx8bqpuf1RX6eIGo1Jt7wAVmL8
 WATVKSeLH42ZpxTD+EaYw7H4yan+WCo=
X-Proofpoint-GUID: yN57_UZQ4q3jgHo6NBr5xlrxriyglEuF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX42CbL6OygAQK
 hUrct59OwT1zULJuGSmZsUun3OL3V5jhgBN9lYxgFlgJpjljEq2EFjjqwYdJHM3Kj3eU2FfDVHh
 pVnSBel+XBj56Cg6wx6QJJcw7WwOM6rP9vkAl+dZtTYfYAWZEhLc8jypGd5XDDbTfw/ePLd4bqM
 /mArmM+dngnYa5MELa9h7ystDcwUKagpU08g5iXHo8TbavsJL3UMl2WRFzAoFHWqedaDnJOMHov
 x/ovtPWP3gP+4Tlgq2XKKeE8o58P3SzyW5S0Vd72/ZtAI6JKvlmWUKQPUgC9lA3HuTeeWPplc/r
 2wL/CEmK4aSvXfoMYp6x0I2QfcgJQb/0YoyWLbL9SXMczjYNNqK9cdSPvDzTgbwtvwHkEP8qqRb
 4Q63Gbj8vDP7HJicAu0QLetKKsGrQAnklIJzsSVuj3DrUMl6+lPHqCrnTvRKMiAMlrLn20g97DH
 WWNHg/I/1Nq81rZV0tQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

Hi,
thanks for the review.

On 12/15/26 2:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] pseries/plpks: missing flush confirmation on revoke and
>    unrevoke
> - [Medium] pseries/plpks: 64KB order-4 alloc in
>    plpks_is_wrapping_key_revoked()
> - [Low] pseries/plpks: plpks_get_object_labels() leaks raw format,
>    returns count len
> - [Low] pseries/plpks: plpks_get_object_labels() aborts on short OS
>    object labels
> - [Low] pseries/plpks: plpks_get_object_labels() lacks H_CONTINUE
>    progress check
> - [Low] pseries/plpks: plpks_get_object_labels() over-allocates and
>    churns buffers
> - [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
>    validation
> - [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
> --


Valid, to be addressed in v8 (only hardening fixes though):
- [Low] pseries/plpks: plpks_get_object_labels() aborts on short OS
   object labels
- [Low] pseries/plpks: plpks_get_object_labels() lacks H_CONTINUE
   progress check

Not changed:
- Flush confirmation on revoke and unrevoke is not needed.
- I don't see the remaining findings as bugs in this series, so I'm 
leaving them as is.


Thanks,
Srish


>
> commit 1b065aff58c72be2be1845e8c9a8cadf4e391dc7
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> pseries/plpks: add HCALLs for PKWM wrapping key life cycle management
>
> This commit adds hypervisor call definitions and PLPKS wrapper functions
> for revoking, unrevoking, deleting, and checking the revocation state of
> PKWM wrapping keys, as well as retrieving object labels via
> H_PKS_GET_OBJECTLABELS.
>
>> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/plpks.h
>> index 8b2ffb27db5a6..707c9ce14365e 100644
>> --- a/arch/powerpc/include/asm/plpks.h
>> +++ b/arch/powerpc/include/asm/plpks.h
> [ ... ]
>> @@ -123,6 +124,20 @@ int plpks_wrap_object(u8 **input_buf, u64 input_len, u16 wrap_flags,
>>   
>>   int plpks_unwrap_object(u8 **input_buf, u64 input_len,
>>   			u8 **output_buf, u64 *output_len);
>> +
>> +int plpks_revoke_wrapping_key(struct plpks_var *var);
>> +
>> +int plpks_unrevoke_wrapping_key(struct plpks_var *var);
>> +
>> +int plpks_del_wrapping_key(struct plpks_var *var);
>> +
>> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var);
>> +
>> +int plpks_get_object_labels(u8 **output_buf, u64 *output_len,
>> +			    char *comp_prefix);
> [Severity: Low]
> Should plpks_get_object_labels() avoid exposing the raw hypervisor wire
> format and overloading output_len as an entry count?
>
> In the sibling plpks_wrap_object() and plpks_unwrap_object() APIs,
> output_len is a byte length, whereas plpks_get_object_labels() stores
> the number of matching labels in output_len and discards
> output_buf_offset.  Callers receive raw H_PKS_GET_OBJECTLABELS records
> embedding the file-private struct label_attr without a byte-length bound
> or documented layout.  Returning parsed entries (for example via struct
> plpks_var_name_list) or exposing an explicit count and byte length would
> keep the internal wire format inside plpks.c.
>
>> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
>> index d5adc563f71f0..1338f264cce5f 100644
>> --- a/arch/powerpc/platforms/pseries/plpks.c
>> +++ b/arch/powerpc/platforms/pseries/plpks.c
> [ ... ]
>> @@ -315,6 +336,7 @@ static int _plpks_get_config(void)
>>   	signedupdatealgorithms = be64_to_cpu(config->signedupdatealgorithms);
>>   	wrappingfeatures = be64_to_cpu(config->wrappingfeatures);
>>   	wrapsupport = config->flags & PPC_BIT8(PLPKS_WRAP_INTERFACE_BIT);
>> +	revokesupport = config->flags & PPC_BIT8(PLPKS_REVOKE_INTERFACE_BIT);
>>   
>>   	// Validate that the numbers we get back match the requirements of the spec
>>   	if (maxpwsize < 32) {
> [Severity: Low]
> Does _plpks_get_config() leave revokesupport set to true if the
> subsequent configuration validation checks fail?
>
> When any validation check returns -EIO during pseries_plpks_init(),
> initialization aborts before PLPKS is set up, yet
> plpks_revoke_is_supported() still returns true and bypasses the support
> gate in plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key().
> Assigning revokesupport only after validation succeeds avoids leaking
> stale state on the error path.
>
> [ ... ]
>
>> @@ -910,6 +929,23 @@ bool plpks_wrapping_is_supported(void)
>>   }
>>   EXPORT_SYMBOL_GPL(plpks_wrapping_is_supported);
> [ ... ]
>> +bool plpks_revoke_is_supported(void)
>> +{
>> +	return revokesupport;
>> +}
> [Severity: Low]
> Is there a data race on revokesupport between _plpks_get_config() and
> plpks_revoke_is_supported()?
>
> CPU0                                 CPU1
> used_space_show()                    plpks_revoke_wrapping_key()
>    plpks_get_usedspace()                plpks_revoke_is_supported()
>      _plpks_get_config()                  return revokesupport;  <-- data race
>        revokesupport = ...;
>
> _plpks_get_config() runs at runtime without locking whenever userspace
> reads /sys/firmware/plpks/config/used_space, doing a plain store to
> revokesupport concurrently with plain loads here.  Using
> READ_ONCE()/WRITE_ONCE() or initializing capability flags only once at
> boot avoids KCSAN data race reports.
>
> [ ... ]
>
>> @@ -1205,6 +1241,475 @@ int plpks_unwrap_object(u8 **input_buf, u64 input_len, u8 **output_buf,
> [ ... ]
>> +int plpks_revoke_wrapping_key(struct plpks_var *var)
>> +{
> [ ... ]
>> +	rc = plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
>> +			 virt_to_phys(label), label->size, objrevokeflags);
>> +
>> +	pseries_status = rc;
>> +	rc = pseries_status_to_err(rc);
> [Severity: Medium]
> Should plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key()
> call plpks_confirm_object_flushed(label, auth) after the hcall succeeds?
>
> Every other persistent object mutation in plpks.c
> (plpks_signed_update_var(), plpks_write_var(), plpks_remove_var(), and
> plpks_gen_wrapping_key()) waits for non-volatile flush confirmation via
> plpks_confirm_object_flushed().  Returning immediately risks losing a
> revocation or unrevocation across an unexpected crash or power loss
> before the hypervisor finishes flushing the policy change.
>
> Note that plpks_confirm_object_flushed() already returns a Linux errno,
> so its return value should not be passed through pseries_status_to_err().
>
> [ ... ]
>
>> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var)
>> +{
> [ ... ]
>> +	rc = plpks_read_var(PLPKS_OS_OWNER, &read_var);
> [Severity: Medium]
> Can calling plpks_read_var() here trigger costly 64KB allocations and
> unnecessary zeroing on every revocation check?
>
> plpks_is_wrapping_key_revoked() only inspects the 4-byte policy returned
> alongside -EPERM, yet plpks_read_var() unconditionally allocates
> kzalloc(maxobjsize, GFP_KERNEL) and wipes it again in kfree_sensitive().
> On PLPKS v3 systems with large object support, maxobjsize is 0xFFFF
> (65,535 bytes), which is an order-4 allocation on CONFIG_PPC_4K_PAGES
> (exceeding PAGE_ALLOC_COSTLY_ORDER) and can fail with -ENOMEM under
> fragmentation, breaking wrapping key deletion.  Even with 64KB pages,
> every check zeroes 128KB of memory unnecessarily.
>
> Passing a small scratch buffer directly to H_PKS_READ_OBJECT when only
> the policy is needed would avoid this.
>
> [ ... ]
>
>> +int plpks_get_object_labels(u8 **output_buf, u64 *output_len,
>> +			    char *comp_prefix)
>> +{
> [ ... ]
>> +			continuetoken = retbuf[1];
>> +
>> +			labels_count = retbuf[0];
>> +			if (!labels_count) {
>> +				kfree(labels_buf);
>> +				labels_buf = NULL;
>> +				/* H_CONTINUE with no labels cannot progress */
>> +				if (rc == -EAGAIN) {
>> +					rc = -EIO;
>> +					goto out_free_output_buf;
>> +				}
>> +				break;
>> +			}
> [Severity: Low]
> Can plpks_get_object_labels() loop until memory exhaustion if H_CONTINUE
> does not advance continuetoken?
>
> The loop checks for labels_count == 0 on H_CONTINUE, but overwrites
> continuetoken with retbuf[1] without verifying that retbuf[1] is
> non-zero and different from the previous token.  A non-conforming
> hypervisor returning H_CONTINUE with labels_count > 0 and a zero or
> repeated token would grow *output_buf via krealloc() on every iteration
> until allocation fails or OOM is triggered.
>
> [ ... ]
>
>> +			output_buf_len += PLPKS_OBJLABEL_BUF_SIZE;
>> +
>> +			tmp_buf = krealloc(*output_buf, output_buf_len,
>> +					   GFP_KERNEL);
> [Severity: Low]
> Does plpks_get_object_labels() unnecessarily churn labels_buf and
> over-allocate *output_buf?
>
> labels_buf is allocated with kzalloc() and freed on every H_CONTINUE
> iteration instead of being reused across the loop.  In addition,
> *output_buf grows linearly by 4KB on every non-empty batch before prefix
> filtering and is never shrunk when *output_len > 0; on a keystore with
> many objects from other components, this wastes physically contiguous
> kmalloc space and causes quadratic spare-byte zeroing in __do_krealloc()
> when init_on_alloc is enabled.
>
> Allocating labels_buf once before the loop and growing *output_buf only
> when matching entries need space avoids both issues.
>
> [ ... ]
>
>> +				if (label_len < sizeof(struct label_attr) ||
>> +				    labels_buf_offset + obj_label_entry_size >
>> +				    PLPKS_OBJLABEL_BUF_SIZE) {
>> +					rc = -EIO;
>> +					goto out_free_labels_buf;
>> +				}
> [Severity: Low]
> Should an OS-owned object with a label shorter than
> sizeof(struct label_attr) be skipped rather than aborting the entire
> enumeration?
>
> H_PKS_GET_OBJECTLABELS returns all PLPKS_OS_OWNER objects, while struct
> label_attr is a Linux-internal convention rather than a PAPR minimum
> label length.  If any non-Linux or hypervisor-provisioned OS object has
> a label shorter than 16 bytes, returning -EIO here discards all
> previously matched labels.  Once the buffer bounds check passes,
> advancing labels_buf_offset and continuing would skip non-matching short
> labels cleanly.
>
