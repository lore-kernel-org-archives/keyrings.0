Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423969;
	b=SUgVtWWSZDaI3Xrix6CshrK8Zz5aaF9KCvYGu1dbZTWRZtq9VKK3BgKFmiTzEwyG2qHf
	 /ly8SHdT7zS78ZRBCsSLlSZZAT+LJ06q1VzrKv9lDJS2CJ0M2+jpTPkEbwwqzbU3lK3M+
	 27l6O9yaHsMRTR/8AStUs7VguoZsJ+RTocTO8Mb//kmIvfGeD36ynPUsSDMl7ENmYSWdE
	 9hJWD1k7CEtfOimod7ouacYTYL1V363vWH1+eLpdltSV5s9RqM/4WWuQSJJgPXr06NooJ
	 bGnxm8KUYSysTYclCDv4rqgV0UEaEfRihYzXWUhlO9F1ysIBF+k3444s/hxJk9TN0pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423969;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=zo91VtKX66OVeMIXANEYoucIfbQ73pavDjhsWuN/VW19qRmtDezgWO/4BB5hntaVMf1Q
	 eCgFJJxw8DWfqOz2K5CbKQUvYzFGeC7Bdpkrh1YBJ3RZIYNO4WWz3wB75/23VRFhpTM1t
	 nseBUjzH7y/qTdafx5d4peT6CaEM05KXlh2IFUrRKN0SDiSRCa1UEgM4zLgkaCC0a2tgM
	 dvJ5Ui9pP3pxACBVvFXiwOLv9X1vSx1zspU9VJDF4SiZ7SLBHksVKorQqLTqu3n17vuSp
	 wYNjA5XlwA7CdsAXcwj93y0KC0esOtUH9uhA0VLwgvaaCP1Y2x0AHaOIjsFhFYQWghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NHk2BxcB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rZb5KPIj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Tedc8ggp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JZ3vB4We;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA00606A329
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NHk2BxcB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rZb5KPIj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Tedc8ggp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JZ3vB4We
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A5C7E1F78E;
	Wed, 16 Dec 2026 12:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423967; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=NHk2BxcBuw0/xIda4jhCWd2hs50VCLx+R5Ib5769tPG+ACSCWLzV0hTEt8o3aNWM5JRgBf
	GU3P3nFHdCSFPvWFimpZHg+ewVuJNP/T1K6XKuoQ1YIGIZyfG/zVgTFywOcSo2hnRYo95E
	OhTn61oAhFlhsEeeVgKSyaR/4Y+JKIs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423967;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=rZb5KPIjAXDLUhH626LMMHZ0763gHgtTlCN77zjK3Qe6aQSX3LD26Z8s8iIl/DM/OWpDUv
	Uk+TMpPdX92feMBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423966; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=Tedc8ggpFvsyw7K/HgGkpZwEGJz7305xqcGEr6BHwZQoneSiUolSAOXZH8B407mAp8kY54
	XGkjRImGnt3v1hTS4UVjHbV4xmVKNbnvZuMc+RhEe4eKU7Ab33Lpf3u69V91S5Uhp4vmG0
	UXVoym9CgYSytWyM7uPpNTvBhauZdik=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423966;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=JZ3vB4We9VsPgH5UQYV/Xf9POAZKCO4Qef1Vy+u1TBNryhXatj9WvSS095oL116AJPT6Mz
	liYcz/3MQ6n9xsAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6E81313505;
	Wed, 16 Dec 2026 12:26:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NSTdFV6DImt8JgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:26:06 +0000
Message-ID: <d10a2cac-fe9b-449d-abb3-18e0c648ed03@suse.de>
Date: Wed, 16 Dec 2026 13:26:06 +0100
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
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
 <sashiko-outbox-272979@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-272979@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/16/26 1:11 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-keyring: unused linux/seq_file.h include in keyring.c
> --
> 
> commit 1b762d0a23aa2a50fe409ab24c45491dd66224ca
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: use user_describe()
> 
> This commit removes the custom nvme_tls_psk_describe() callback and switches
> nvme_tls_psk_key_type to use the generic user_describe() function.
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 87cb51e1f5a7f..f3b6fb60b312b 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
>> @@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>>   
>> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
>> -{
>> -	seq_puts(m, key->description);
>> -	seq_printf(m, ": %u", key->datalen);
>> -}
>> -
>>   static bool nvme_tls_psk_match(const struct key *key,
>>   			       const struct key_match_data *match_data)
>>   {
> 
> [Severity: Low]
> Can #include <linux/seq_file.h> also be removed from
> drivers/nvme/common/keyring.c?  nvme_tls_psk_describe() was the only user of
> seq_puts() and seq_printf() in this file, and include/linux/key.h already
> forward-declares struct seq_file for key_type.describe and user_describe().
> 
Yeah, we can do that.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
