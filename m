Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416918;
	b=jCtO4+mFGIEer/JQdI4dFBzWKX4qQc4CyFoaUnrfulDwE9xwCGdw6ysL7p+EAVdGh1zA
	 X0rXYoHnulDhVr92B6tvqz26CmyZRRoYgxjppQtb5bZCbVd3jIqk4f2f7KjqpjJs1w0Ua
	 2z//A+vZ5BUjT/59ACbgek3AITtTNzrCDa56/DklHE9raxinN8Nbjrv2kXcJtIbgXv75O
	 56UThb16YdAHlUvmsYmN/xNc0F9gWP2+llc9jwnA64yr5CAscUVz3sJI5NJFUQP6zJ9FA
	 o/uqoWuyGKm4DntSlDy+XpxzKBm4x++k71vnLUNCCMbCsM8URI9bpRA49pIrjl+mfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FxApmKHWpVst52DYz1ff2LfbgyvuO4dgFBZw3FgEX9s=;
	b=YKZhBB5iyCcjGKywwvBEOTJs43AYbxXpfiOHsxoBzY85Un8ES8nVKJQKIVLcjELSQsJ/
	 5mcypC4VrUtXRQkTJpCfg9Q2uFbfkaKD/5tWLs4RJJJ/w35truRoA9D6q/E+1+zsZTQVT
	 ADmGsqOQ+FcTsCoWURD2bKspav9KyXjmWljEfpg2ubOFlbopOdOis+UNaQuEysKsCCNhn
	 4k/ZFGwEhJzIqapdtHFW01b8HbimpXn8uKRbT0vtJB/G98RNsiv8gIGG6MwwPGBZgbbYZ
	 K3AUNcCRi5r7W5c6W2xGnG657v98rVdyEkP7oosS6O7V154KQCCdRg5nPPvdViKRkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KOlZ1EEl;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D89A606A31F;
	Wed, 16 Dec 2026 10:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D89A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KOlZ1EEl
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Uloq1942280;
	Wed, 16 Dec 2026 10:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=FxApmK
	HWpVst52DYz1ff2LfbgyvuO4dgFBZw3FgEX9s=; b=KOlZ1EEluEkLwt4KBRwN5O
	xETZpoVR6EtO9kD7N0DxgHpbRzswB/eyh9UYlA4ipe6xTi7hRWOPEEOUXI2QxORB
	T4R+nbB7BdqbCLwkVD8X5MIxm1f2dm83Yjfms1s9lQbJn8PlvTF2LthyqoOx67YN
	RwnuqIEwgHheqjN5RTui3ggKHP7ae1I7JyPHcndf2fTTpD+P74QdXsAwEtIK6KRg
	A1TRxHjqk2EZpOaTFf2oSdrcY8w7CRb0ucNSZK/v0U5cBmnSxmFf2CL88mh+Hw7v
	VnIAlTS6ZajqVPDZa7wANnsjXytEcxr2KzQEmyZt1UBnS+sPyL2pULFMqczdLr2g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfvh7h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JPbw714944;
	Wed, 16 Dec 2026 10:28:19 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h5vy8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:28:19 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGASHmD64618798
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:28:17 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B58158052;
	Wed, 16 Dec 2026 10:28:17 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 12B8458067;
	Wed, 16 Dec 2026 10:28:13 +0000 (GMT)
Received: from [9.67.109.149] (unknown [9.67.109.149])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:28:12 +0000 (GMT)
Message-ID: <f5b76caa-4cf0-461f-b3cc-958dcc802acc@linux.ibm.com>
Date: Wed, 16 Dec 2026 15:58:11 +0530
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
Subject: Re: [PATCH v7 8/9] keys/trusted_keys: enable PKWM wrapping key
 selection by label
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-security-module@vger.kernel.org,
        nayna@linux.ibm.com, rnsastry@linux.ibm.com
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-9-ssrish@linux.ibm.com>
 <sashiko-outbox-270277@kernel.org>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <sashiko-outbox-270277@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: vpsEv_t1e3Bz7Juz9ImhXrxPl-KcscZr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX/EDcYyMCY+cW
 kT6mM1BB4/zxWLf1UYqhlbznvpEdPNGFtjm7XbVSUKb5JKISLAy/SfZEtk+r0keyt78a8p9gY8J
 I9gYGKIfVhb0sCVBWh0VnRb0k5vWx/4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXx37omjScngWE
 sS0zcRJ+mDJ7Io4fVBK2q0GvrKxFN71vhrpQfflSNW8eqZLaldkyYdGFRgTyzfpNBFYUBxXZODZ
 HkZGgJUwzY0+bruvMGXklZrElYKxubMlx67lXnocu4v2Pahw5B6BrC8CyTR2shOXbtK51oiUuIc
 9Hk4mO71xmX0IuZ38xYkzcVleY7ALVcYXI/ky1hMjpw5CSMZo7qbVW9UbrqlMfhFwAAUrHxOdnO
 6nyYS2D+07LGOOETtLaxQGuaBM0RNZGrqSrwKNyAluqUbA75xXlGqahVsuVjX7PS9xgtjadPSjU
 QzL9hV8uuWshBefwqRcW+gf0YMgbml3YtCNqQaX128QUZmdbHHE5GJ3ns4SjsnAa5s9mIcmh+Oe
 pSF3MTWWOb7bZ7H6Ekhn/8O3nIonGe6XitKECVAZSw1CbtuFuf06fVmjB6hYGt5/V1+JBh+BbZY
 3aKTEyUkvsy2vlRWs7Q==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b2267c4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=xbPE-Ve3t64NdmFVE6oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: h-J_mWa550yKgaeA2crQUUyn7qNYFS_o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

Hi,
thanks for the review.

On 12/15/26 2:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] keys/trusted_keys: unratelimited pr_err() flood via
>    wrapping_key= option


These messages predate this series and patch 8 does not add new ones, so
I'd prefer to keep them as they are for diagnostic purposes.

Thanks,
Srish


> --
>
> commit 09154267706f241da1a2b5085718204bd74597ad
> Author: Srish Srinivasan <ssrish@linux.ibm.com>
>
> keys/trusted_keys: enable PKWM wrapping key selection by label
>
> This patch extends the PKWM trusted key source and PLPKS wrapping helpers
> to accept a user-specified wrapping key label via a new wrapping_key= option,
> falling back to the default wrapping key when no label is provided.
>
>> diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/trusted-keys/trusted_pkwm.c
>> index b5c3d17be475c..c44b50d68d4c2 100644
>> --- a/security/keys/trusted-keys/trusted_pkwm.c
>> +++ b/security/keys/trusted-keys/trusted_pkwm.c
> [ ... ]
>
>> @@ -108,8 +117,18 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
>>   
>>   	pkwm = options->private;
>>   
>> +	if (pkwm->wrapping_key_label[0]) {
>> +		var.name = (u8 *)pkwm->wrapping_key_label;
>> +		var.namelen = strlen(pkwm->wrapping_key_label);
>> +	} else {
>> +		var.name = (u8 *)PLPKS_DEFAULT_WRAPKEY_LABEL;
>> +		var.namelen = strlen(PLPKS_DEFAULT_WRAPKEY_LABEL);
>> +	}
>> +	var.os = PLPKS_VAR_LINUX;
>> +	var.component = PLPKS_WRAPKEY_COMPONENT;
>> +
>>   	rc = plpks_wrap_object(&input_buf, input_len, pkwm->wrap_flags,
>> -			       &output_buf, &output_len);
>> +			       &output_buf, &output_len, &var);
>>   	if (!rc) {
>>   		memcpy(p->blob, output_buf, output_len);
>>   		p->blob_len = output_len;
> [Severity: Medium]
> Can an unprivileged user flood the kernel log via the new wrapping_key=
> option?
>
> Any unprivileged local user can call add_key(2) (trusted_instantiate() ->
> trusted_pkwm_seal()) with a nonexistent wrapping_key= label.  On each
> failure, both plpks_wrap_object() and trusted_pkwm_seal() emit an
> unratelimited pr_err() (the one in plpks_wrap_object() is also missing a
> trailing newline), followed by a pr_info() in trusted_instantiate().
>
> Calling this in a loop allows flooding dmesg and evicting other kernel
> diagnostics.  Using pr_err_ratelimited() or downgrading expected
> user-input errors (-ENOENT and -EPERM) to pr_debug() would prevent this.
>
